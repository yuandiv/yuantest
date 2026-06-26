# -*- coding: utf-8 -*-

import logging
from django.utils import timezone
from core.viewset import CustomModelViewSet
from rest_framework import permissions
from rest_framework.decorators import action
from rest_framework.views import APIView
from rest_framework.response import Response as DRFResponse
from .models import KnowledgeBase, KnowledgeDocument, DocumentChunk, KnowledgeBaseAgent
from .serializers import (
    KnowledgeBaseSerializer,
    KnowledgeDocumentSerializer,
    DocumentChunkSerializer,
    KnowledgeBaseAgentSerializer,
    KnowledgeSearchSerializer,
    EmbeddingTestSerializer,
)
from .services.retrieval_service import retrieval_service
from .services.ingestion_pipeline import ingest_document, vectorize_document, delete_document_from_knowledge_base
from .services.embedding_service import EmbeddingService
from core.response import JsonResponse

logger = logging.getLogger(__name__)


class KnowledgeBaseViewSet(CustomModelViewSet):
    """知识库管理"""

    queryset = KnowledgeBase.objects.all()
    serializer_class = KnowledgeBaseSerializer
    permission_classes = [permissions.IsAuthenticated]

    @action(detail=True, methods=["get"])
    def stats(self, request, pk=None):
        """知识库统计信息"""
        instance = self.get_object()
        doc_count = instance.documents.count()
        vector_count = sum(d.chunks.count() for d in instance.documents.all())
        completed = instance.documents.filter(status='completed').count()
        failed = instance.documents.filter(status='failed').count()
        return JsonResponse(data={
            "doc_count": doc_count,
            "vector_count": vector_count,
            "completed": completed,
            "failed": failed,
        }, msg="获取成功")


class KnowledgeDocumentViewSet(CustomModelViewSet):
    """知识库文档管理"""

    queryset = KnowledgeDocument.objects.all()
    serializer_class = KnowledgeDocumentSerializer
    permission_classes = [permissions.IsAuthenticated]

    def get_queryset(self):
        queryset = super().get_queryset()
        knowledge_base_id = self.request.query_params.get("knowledge_base")
        if knowledge_base_id:
            queryset = queryset.filter(knowledge_base_id=knowledge_base_id)
        return queryset

    @action(detail=True, methods=["post"])
    def reprocess(self, request, pk=None):
        """重新处理文档（重新分块、嵌入和向量化）"""
        instance = self.get_object()
        result = vectorize_document(document_id=str(instance.id))
        if "error" in result:
            return JsonResponse(msg=result["error"], code=500)
        return JsonResponse(data=result, msg="重新处理完成")

    @action(detail=True, methods=["post"])
    def vectorize(self, request, pk=None):
        """向量化文档：对已添加的文档执行分块、嵌入和向量存储"""
        instance = self.get_object()
        result = vectorize_document(document_id=str(instance.id))
        if "error" in result:
            return JsonResponse(msg=result["error"], code=500)
        return JsonResponse(data=result, msg="向量化完成")

    @action(detail=False, methods=["post"])
    def batch_vectorize(self, request):
        """批量向量化：对指定知识库中所有待处理的文档执行向量化"""
        knowledge_base_id = request.data.get("knowledge_base_id")
        if not knowledge_base_id:
            return JsonResponse(msg="缺少知识库ID", code=400)

        from apps.tools.knowledge.models import KnowledgeDocument

        pending_docs = KnowledgeDocument.objects.filter(
            knowledge_base_id=knowledge_base_id,
            status="pending",
        )
        if not pending_docs.exists():
            return JsonResponse(msg="没有待向量化的文档", code=400)

        results = {"success": 0, "failed": 0, "details": []}
        for doc in pending_docs:
            result = vectorize_document(document_id=str(doc.id))
            if "error" in result:
                results["failed"] += 1
                results["details"].append({"document_id": str(doc.id), "title": doc.title, "error": result["error"]})
            else:
                results["success"] += 1
                results["details"].append({"document_id": str(doc.id), "title": doc.title, "status": "completed"})

        return JsonResponse(data=results, msg=f"批量向量化完成，成功 {results['success']} 个，失败 {results['failed']} 个")

    @action(detail=False, methods=["post"])
    def add_from_url(self, request):
        """从 URL 添加到知识库（仅添加文档，不执行向量化）"""
        knowledge_base_id = request.data.get("knowledge_base_id")
        url = request.data.get("url")
        if not knowledge_base_id or not url:
            return JsonResponse(msg="缺少必要参数", code=400)

        from apps.tools.knowledge.models import KnowledgeBase, KnowledgeDocument
        from apps.tools.knowledge.services.text_extractor import strip_html

        try:
            kb = KnowledgeBase.objects.get(id=knowledge_base_id)
        except KnowledgeBase.DoesNotExist:
            return JsonResponse(msg="知识库不存在", code=400)

        import httpx
        try:
            response = httpx.get(url, timeout=30.0, follow_redirects=True)
            response.raise_for_status()
            content = strip_html(response.text)
        except Exception as e:
            return JsonResponse(msg=f"URL 获取失败: {e}", code=500)

        title = request.data.get("title") or url
        doc = KnowledgeDocument.objects.create(
            knowledge_base=kb,
            source_type="url",
            title=title,
            content=content,
            word_count=len(content),
            status="pending",
            metadata={"source_url": url},
        )

        # 更新知识库文档计数
        kb.doc_count = kb.documents.count()
        kb.save(update_fields=["doc_count", "update_time"])

        return JsonResponse(
            data={"document_id": str(doc.id), "status": "pending"},
            msg="URL 添加成功，请执行向量化操作",
        )

    @action(detail=False, methods=["post"])
    def add_from_text(self, request):
        """从纯文本添加到知识库（仅添加文档，不执行向量化）"""
        knowledge_base_id = request.data.get("knowledge_base_id")
        title = request.data.get("title", "")
        text = request.data.get("text", "")
        if not knowledge_base_id or not text:
            return JsonResponse(msg="缺少必要参数", code=400)

        from apps.tools.knowledge.models import KnowledgeBase, KnowledgeDocument

        try:
            kb = KnowledgeBase.objects.get(id=knowledge_base_id)
        except KnowledgeBase.DoesNotExist:
            return JsonResponse(msg="知识库不存在", code=400)

        doc = KnowledgeDocument.objects.create(
            knowledge_base=kb,
            source_type="text",
            title=title or "未命名文档",
            content=text,
            word_count=len(text),
            status="pending",
        )

        # 更新知识库文档计数
        kb.doc_count = kb.documents.count()
        kb.save(update_fields=["doc_count", "update_time"])

        return JsonResponse(
            data={"document_id": str(doc.id), "status": "pending"},
            msg="文本添加成功，请执行向量化操作",
        )

    @action(detail=False, methods=["post"])
    def add_from_file(self, request):
        """从上传文件添加到知识库（仅添加文档，不执行向量化）"""
        knowledge_base_id = request.data.get("knowledge_base_id")
        file = request.FILES.get("file")
        if not knowledge_base_id or not file:
            return JsonResponse(msg="缺少必要参数", code=400)

        import tempfile
        import os
        from apps.tools.knowledge.models import KnowledgeBase, KnowledgeDocument

        # 验证知识库存在
        try:
            kb = KnowledgeBase.objects.get(id=knowledge_base_id)
        except KnowledgeBase.DoesNotExist:
            return JsonResponse(msg="知识库不存在", code=400)

        # 保存到临时文件
        suffix = os.path.splitext(file.name)[1] or ".tmp"
        with tempfile.NamedTemporaryFile(delete=False, suffix=suffix) as tmp:
            for chunk in file.chunks():
                tmp.write(chunk)
            tmp_path = tmp.name

        try:
            # 提取文本
            content = _extract_file_text(tmp_path, file.name)
            if content is None:
                return JsonResponse(msg=f"不支持的文件类型: {suffix}", code=500)

            # 创建文档记录（仅添加，不执行向量化）
            doc = KnowledgeDocument.objects.create(
                knowledge_base=kb,
                source_type="file",
                title=file.name,
                content=content,
                word_count=len(content),
                status="pending",
                metadata={"original_filename": file.name, "file_size": file.size},
            )

            # 更新知识库文档计数
            kb.doc_count = kb.documents.count()
            kb.save(update_fields=["doc_count", "update_time"])

            return JsonResponse(
                data={"document_id": str(doc.id), "status": "pending"},
                msg="文件添加成功，请执行向量化操作",
            )
        finally:
            try:
                os.unlink(tmp_path)
            except Exception:
                pass

    def destroy(self, request, *args, **kwargs):
        """删除文档（同时删除向量）- 同步处理"""
        from apps.tools.knowledge.models import KnowledgeDocument, DocumentChunk
        from apps.tools.knowledge.services.vector_store import get_vector_store

        instance = self.get_object()
        kb = instance.knowledge_base
        namespace = str(kb.id)

        # 删除向量
        vector_ids = list(instance.chunks.values_list("vector_id", flat=True))
        if vector_ids:
            try:
                vector_store = get_vector_store()
                vector_store.delete_vectors(namespace, vector_ids)
            except Exception as e:
                logger.warning(f"向量删除失败（不影响文档删除）: {e}")

        # 删除文档（级联删除 chunks）
        title = instance.title
        instance.delete()

        # 更新知识库统计
        kb.doc_count = kb.documents.count()
        kb.vector_count = sum(d.chunks.count() for d in kb.documents.all())
        kb.save(update_fields=["doc_count", "vector_count", "update_time"])

        logger.info(f"文档删除成功: {title}")
        return JsonResponse(msg="删除成功")


class DocumentChunkViewSet(CustomModelViewSet):
    """文档分块管理"""

    queryset = DocumentChunk.objects.all()
    serializer_class = DocumentChunkSerializer
    permission_classes = [permissions.IsAuthenticated]

    def get_queryset(self):
        queryset = super().get_queryset()
        document_id = self.request.query_params.get("document")
        if document_id:
            queryset = queryset.filter(document_id=document_id)
        return queryset


class KnowledgeBaseAgentViewSet(CustomModelViewSet):
    """知识库-智能体关联管理"""

    queryset = KnowledgeBaseAgent.objects.all()
    serializer_class = KnowledgeBaseAgentSerializer
    permission_classes = [permissions.IsAuthenticated]


class KnowledgeSearchView(APIView):
    """知识库搜索"""

    permission_classes = [permissions.IsAuthenticated]
    serializer_class = KnowledgeSearchSerializer

    def post(self, request):
        query = request.data.get("query", "")
        knowledge_base_ids = request.data.get("knowledge_base_ids", [])
        top_k = request.data.get("top_k", 4)
        similarity_threshold = request.data.get("similarity_threshold", 0.25)

        if not query or not knowledge_base_ids:
            return DRFResponse({"code": 400, "msg": "缺少必要参数", "data": []})

        results = retrieval_service.search(
            query=query,
            knowledge_base_ids=knowledge_base_ids,
            top_k=top_k,
            similarity_threshold=similarity_threshold,
        )
        return DRFResponse({"code": 2000, "msg": "搜索成功", "data": results})


class EmbeddingTestView(APIView):
    """测试嵌入连接"""

    permission_classes = [permissions.IsAuthenticated]
    serializer_class = EmbeddingTestSerializer

    def post(self, request):
        config = {
            "api_url": request.data.get("api_url", ""),
            "api_key": request.data.get("api_key", ""),
            "embedding_model": request.data.get("embedding_model", "BAAI/bge-small-zh-v1.5"),
        }

        try:
            service = EmbeddingService(config)
            result = service.embed_query("测试连接")
            if result:
                return DRFResponse({
                    "code": 2000,
                    "msg": "连接成功",
                    "data": {"dimensions": len(result)},
                })
            return DRFResponse({"code": 5000, "msg": "嵌入结果为空", "data": None})
        except Exception as e:
            return DRFResponse({"code": 5000, "msg": f"连接失败: {str(e)}", "data": None})


def _extract_file_text(file_path: str, original_name: str):
    """从上传文件同步提取文本（自包含实现，不依赖 async）"""
    import os
    ext = os.path.splitext(original_name)[1].lower()

    try:
        if ext in ('.txt', '.md', '.py', '.js', '.ts', '.vue', '.html', '.css',
                   '.json', '.xml', '.yaml', '.yml', '.log', '.csv', '.sql',
                   '.sh', '.bat', '.ini', '.cfg', '.conf'):
            with open(file_path, 'r', encoding='utf-8', errors='replace') as f:
                return f.read()
        elif ext == '.pdf':
            return _extract_pdf_text(file_path)
        elif ext == '.docx':
            return _extract_docx_text(file_path)
        else:
            return None
    except Exception as e:
        logger.error(f"文件解析失败 [{original_name}]: {e}")
        return None


def _extract_pdf_text(file_path: str) -> str:
    """同步提取 PDF 文本"""
    try:
        import PyPDF2
        text_parts = []
        with open(file_path, 'rb') as f:
            reader = PyPDF2.PdfReader(f)
            for page in reader.pages:
                page_text = page.extract_text()
                if page_text:
                    text_parts.append(page_text)
        return '\n'.join(text_parts)
    except ImportError:
        pass
    try:
        import fitz
        doc = fitz.open(file_path)
        text_parts = [page.get_text() for page in doc]
        doc.close()
        return '\n'.join(text_parts)
    except ImportError:
        pass
    return ""


def _extract_docx_text(file_path: str) -> str:
    """同步提取 Word(docx) 文本"""
    try:
        from docx import Document
        doc = Document(file_path)
        return '\n'.join(p.text for p in doc.paragraphs)
    except Exception as e:
        logger.warning(f"docx 解析失败: {e}")
        return ""
