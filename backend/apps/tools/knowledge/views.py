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
)
from .services.retrieval_service import retrieval_service
from .services.ingestion_pipeline import ingest_document, delete_document_from_knowledge_base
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
        """重新处理文档"""
        instance = self.get_object()
        import asyncio
        result = asyncio.run(ingest_document(
            knowledge_base_id=str(instance.knowledge_base_id),
            source_type=instance.source_type,
            source_id=str(instance.source_id) if instance.source_id else None,
            title=instance.title,
            text=instance.content if instance.source_type == 'text' else None,
        ))
        if "error" in result:
            return JsonResponse(msg=result["error"], code=500)
        return JsonResponse(data=result, msg="重新处理完成")

    @action(detail=False, methods=["post"])
    def add_from_online(self, request):
        """从在线文档添加到知识库"""
        knowledge_base_id = request.data.get("knowledge_base_id")
        document_id = request.data.get("document_id")
        if not knowledge_base_id or not document_id:
            return JsonResponse(msg="缺少必要参数", code=400)

        import asyncio
        result = asyncio.run(ingest_document(
            knowledge_base_id=knowledge_base_id,
            source_type="online",
            source_id=document_id,
        ))
        if "error" in result:
            return JsonResponse(msg=result["error"], code=500)
        return JsonResponse(data=result, msg="添加成功")

    @action(detail=False, methods=["post"])
    def add_from_offline(self, request):
        """从离线文档添加到知识库"""
        knowledge_base_id = request.data.get("knowledge_base_id")
        document_id = request.data.get("document_id")
        if not knowledge_base_id or not document_id:
            return JsonResponse(msg="缺少必要参数", code=400)

        import asyncio
        result = asyncio.run(ingest_document(
            knowledge_base_id=knowledge_base_id,
            source_type="offline",
            source_id=document_id,
        ))
        if "error" in result:
            return JsonResponse(msg=result["error"], code=500)
        return JsonResponse(data=result, msg="添加成功")

    @action(detail=False, methods=["post"])
    def add_from_url(self, request):
        """从 URL 添加到知识库"""
        knowledge_base_id = request.data.get("knowledge_base_id")
        url = request.data.get("url")
        if not knowledge_base_id or not url:
            return JsonResponse(msg="缺少必要参数", code=400)

        import asyncio
        result = asyncio.run(ingest_document(
            knowledge_base_id=knowledge_base_id,
            source_type="url",
            url=url,
        ))
        if "error" in result:
            return JsonResponse(msg=result["error"], code=500)
        return JsonResponse(data=result, msg="添加成功")

    @action(detail=False, methods=["post"])
    def add_from_text(self, request):
        """从纯文本添加到知识库"""
        knowledge_base_id = request.data.get("knowledge_base_id")
        title = request.data.get("title", "")
        text = request.data.get("text", "")
        if not knowledge_base_id or not text:
            return JsonResponse(msg="缺少必要参数", code=400)

        import asyncio
        result = asyncio.run(ingest_document(
            knowledge_base_id=knowledge_base_id,
            source_type="text",
            title=title,
            text=text,
        ))
        if "error" in result:
            return JsonResponse(msg=result["error"], code=500)
        return JsonResponse(data=result, msg="添加成功")

    def destroy(self, request, *args, **kwargs):
        """删除文档（同时删除向量）"""
        instance = self.get_object()
        import asyncio
        asyncio.run(delete_document_from_knowledge_base(str(instance.id)))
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
    """知识库搜索（测试用）"""

    permission_classes = [permissions.IsAuthenticated]

    async def post(self, request):
        query = request.data.get("query", "")
        knowledge_base_ids = request.data.get("knowledge_base_ids", [])
        top_k = request.data.get("top_k", 4)
        similarity_threshold = request.data.get("similarity_threshold", 0.25)

        if not query or not knowledge_base_ids:
            return DRFResponse({"code": 400, "msg": "缺少必要参数", "data": []})

        results = await retrieval_service.search(
            query=query,
            knowledge_base_ids=knowledge_base_ids,
            top_k=top_k,
            similarity_threshold=similarity_threshold,
        )
        return DRFResponse({"code": 2000, "msg": "搜索成功", "data": results})


class EmbeddingTestView(APIView):
    """测试嵌入连接"""

    permission_classes = [permissions.IsAuthenticated]

    async def post(self, request):
        config = {
            "api_url": request.data.get("api_url", ""),
            "api_key": request.data.get("api_key", ""),
            "embedding_model": request.data.get("embedding_model", "text-embedding-3-small"),
            "embedding_dimensions": request.data.get("embedding_dimensions"),
        }

        try:
            service = EmbeddingService(config)
            result = await service.embed_query("测试连接")
            if result:
                return DRFResponse({
                    "code": 2000,
                    "msg": "连接成功",
                    "data": {"dimensions": len(result)},
                })
            return DRFResponse({"code": 5000, "msg": "嵌入结果为空", "data": None})
        except Exception as e:
            return DRFResponse({"code": 5000, "msg": f"连接失败: {str(e)}", "data": None})


class IngestApiDocsView(APIView):
    """将 OpenAPI Schema 导入知识库"""

    permission_classes = [permissions.IsAuthenticated]

    async def post(self, request):
        from .services.openapi_ingest import ingest_api_docs_to_knowledge_base

        knowledge_base_id = request.data.get("knowledge_base_id")
        recreate = request.data.get("recreate", False)

        try:
            result = await ingest_api_docs_to_knowledge_base(
                knowledge_base_id=knowledge_base_id,
                recreate=recreate,
            )
            if "error" in result:
                return DRFResponse({"code": 5000, "msg": result["error"], "data": None})
            return DRFResponse({"code": 2000, "msg": "API 文档导入成功", "data": result})
        except Exception as e:
            logger.error(f"API 文档导入失败: {e}")
            return DRFResponse({"code": 5000, "msg": f"导入失败: {str(e)}", "data": None})
