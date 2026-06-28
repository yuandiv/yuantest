# -*- coding: utf-8 -*-
"""
摄入流水线
编排文档处理流程：文本提取 → 分块 → 嵌入 → 向量存储
参照 AnythingLLM 的文档摄入流程
"""

import logging
import uuid
from typing import Optional

from .text_splitter import split_text, estimate_token_count
from .embedding_service import EmbeddingService
from .vector_store import get_vector_store
from .text_extractor import (
    extract_from_url,
    extract_from_text,
    extract_from_file,
)

logger = logging.getLogger(__name__)


def vectorize_document(document_id: str) -> dict:
    """
    向量化文档：对已添加的文档执行分块 → 嵌入 → 向量存储
    与文档添加分离，仅关注向量化流程
    """
    from apps.tools.knowledge.models import KnowledgeBase, KnowledgeDocument, DocumentChunk

    try:
        doc = KnowledgeDocument.objects.select_related("knowledge_base").get(id=document_id)
    except KnowledgeDocument.DoesNotExist:
        return {"error": f"文档不存在: {document_id}"}

    kb = doc.knowledge_base

    # 检查嵌入模型配置
    embed_config = kb.embedding_model_config
    if not embed_config:
        return {"error": "知识库未配置嵌入模型，请在AI助手设置 > 模型 中添加并选择嵌入模型"}

    # 更新状态为向量化中
    doc.status = "processing"
    doc.error_message = ""
    doc.save(update_fields=["status", "error_message", "update_time"])

    try:
        # Step 1: 分块
        chunks = split_text(
            doc.content,
            chunk_size=kb.chunk_size,
            chunk_overlap=kb.chunk_overlap,
        )

        if not chunks:
            doc.status = "failed"
            doc.error_message = "文本分块结果为空"
            doc.save(update_fields=["status", "error_message", "update_time"])
            return {"error": "文本分块结果为空"}

        # Step 2: 嵌入
        embedding_service = EmbeddingService({
            "api_url": embed_config.api_url,
            "api_key": embed_config.api_key,
            "embedding_model": embed_config.model_name,
        })

        embeddings = embedding_service.embed_texts(chunks)

        if len(embeddings) != len(chunks):
            doc.status = "failed"
            doc.error_message = f"嵌入数量不匹配: 期望 {len(chunks)}, 实际 {len(embeddings)}"
            doc.save(update_fields=["status", "error_message", "update_time"])
            return {"error": doc.error_message}

        # Step 3: 存储向量
        vector_store = get_vector_store()
        namespace = str(kb.id)
        vectors = []
        chunk_objects = []

        # 先删除旧分块
        DocumentChunk.objects.filter(document=doc).delete()

        for i, (chunk_text, embedding) in enumerate(zip(chunks, embeddings)):
            vector_id = str(uuid.uuid4())
            chunk_hash = EmbeddingService.compute_hash(chunk_text)

            vectors.append({
                "id": vector_id,
                "vector": embedding,
                "content": chunk_text,
                "metadata": {
                    "document_id": str(doc.id),
                    "chunk_index": i,
                    "source_type": doc.source_type,
                    "title": doc.title,
                },
            })

            chunk_objects.append(DocumentChunk(
                document=doc,
                chunk_index=i,
                content=chunk_text,
                token_count=estimate_token_count(chunk_text),
                vector_id=vector_id,
                metadata={
                    "source_type": doc.source_type,
                    "title": doc.title,
                },
                embedding_hash=chunk_hash,
            ))

        # 批量创建分块记录
        DocumentChunk.objects.bulk_create(chunk_objects)

        # 写入向量数据库
        success = vector_store.add_vectors(namespace, vectors)

        if not success:
            doc.status = "failed"
            doc.error_message = "向量存储写入失败"
            doc.save(update_fields=["status", "error_message", "update_time"])
            return {"error": "向量存储写入失败"}

        # 更新文档状态
        doc.status = "completed"
        doc.save(update_fields=["status", "update_time"])

        # 更新知识库统计
        kb.doc_count = kb.documents.count()
        kb.vector_count = sum(d.chunks.count() for d in kb.documents.all())
        kb.save(update_fields=["doc_count", "vector_count", "update_time"])

        # P1 增强：使 BM25 索引缓存失效，下次检索时自动重建
        try:
            from .bm25_retriever import invalidate_bm25_index
            invalidate_bm25_index(str(kb.id))
        except Exception:
            pass

        logger.info(f"文档向量化完成: {doc.title} ({len(chunks)} 个分块)")
        return {
            "document_id": str(doc.id),
            "chunk_count": len(chunks),
            "status": "completed",
        }

    except Exception as e:
        logger.error(f"文档向量化失败: {e}")
        doc.status = "failed"
        doc.error_message = str(e)
        doc.save(update_fields=["status", "error_message", "update_time"])
        return {"error": str(e)}


def ingest_document(
    knowledge_base_id: str,
    source_type: str,
    url: Optional[str] = None,
    title: Optional[str] = None,
    text: Optional[str] = None,
    file_path: Optional[str] = None,
    file_name: Optional[str] = None,
    metadata: Optional[dict] = None,
) -> dict:
    """
    文档摄入主流程
    1. 提取文本
    2. 分块
    3. 嵌入
    4. 存储向量
    """
    from apps.tools.knowledge.models import KnowledgeBase, KnowledgeDocument, DocumentChunk

    try:
        kb = KnowledgeBase.objects.get(id=knowledge_base_id)
    except KnowledgeBase.DoesNotExist:
        return {"error": f"知识库不存在: {knowledge_base_id}"}

    # Step 1: 提取文本
    if source_type == "url" and url:
        result = extract_from_url(url)
    elif source_type == "text" and title and text:
        result = extract_from_text(title, text)
    elif source_type == "file" and file_path and file_name:
        result = extract_from_file(file_path, file_name)
    else:
        return {"error": "参数不完整，支持的来源类型: url（网页URL）、text（纯文本）、file（文件上传）"}

    if "error" in result:
        return result

    # 构建唯一标识：相同标题+来源视为同一文档，用于 update_or_create
    doc_defaults = {
        "title": result["title"],
        "content": result["content"],
        "word_count": len(result["content"]),
        "token_count": estimate_token_count(result["content"]),
        "status": "processing",
        "error_message": "",
    }
    if metadata:
        doc_defaults["metadata"] = metadata

    doc, created = KnowledgeDocument.objects.update_or_create(
        knowledge_base=kb,
        source_type=source_type,
        title=result["title"],
        defaults=doc_defaults,
    )

    try:
        # Step 2: 分块
        chunks = split_text(
            result["content"],
            chunk_size=kb.chunk_size,
            chunk_overlap=kb.chunk_overlap,
        )

        if not chunks:
            doc.status = "failed"
            doc.error_message = "文本分块结果为空"
            doc.save(update_fields=["status", "error_message", "update_time"])
            return {"error": "文本分块结果为空"}

        # Step 3: 嵌入
        embed_config = kb.embedding_model_config
        if not embed_config:
            return {"error": "知识库未配置嵌入模型，请在AI助手设置 > 模型 中添加并选择嵌入模型"}
        embedding_service = EmbeddingService({
            "api_url": embed_config.api_url,
            "api_key": embed_config.api_key,
            "embedding_model": embed_config.model_name,
        })

        embeddings = embedding_service.embed_texts(chunks)

        if len(embeddings) != len(chunks):
            doc.status = "failed"
            doc.error_message = f"嵌入数量不匹配: 期望 {len(chunks)}, 实际 {len(embeddings)}"
            doc.save(update_fields=["status", "error_message", "update_time"])
            return {"error": doc.error_message}

        # Step 4: 存储向量
        vector_store = get_vector_store()
        namespace = str(kb.id)
        vectors = []
        chunk_objects = []

        # 先删除旧分块
        DocumentChunk.objects.filter(document=doc).delete()

        for i, (chunk_text, embedding) in enumerate(zip(chunks, embeddings)):
            vector_id = str(uuid.uuid4())
            chunk_hash = EmbeddingService.compute_hash(chunk_text)

            vectors.append({
                "id": vector_id,
                "vector": embedding,
                "content": chunk_text,
                "metadata": {
                    "document_id": str(doc.id),
                    "chunk_index": i,
                    "source_type": source_type,
                    "title": result["title"],
                },
            })

            chunk_objects.append(DocumentChunk(
                document=doc,
                chunk_index=i,
                content=chunk_text,
                token_count=estimate_token_count(chunk_text),
                vector_id=vector_id,
                metadata={
                    "source_type": source_type,
                    "title": result["title"],
                },
                embedding_hash=chunk_hash,
            ))

        # 批量创建分块记录
        DocumentChunk.objects.bulk_create(chunk_objects)

        # 写入向量数据库
        success = vector_store.add_vectors(namespace, vectors)

        if not success:
            doc.status = "failed"
            doc.error_message = "向量存储写入失败"
            doc.save(update_fields=["status", "error_message", "update_time"])
            return {"error": "向量存储写入失败"}

        # 更新文档状态
        doc.status = "completed"
        doc.save(update_fields=["status", "update_time"])

        # 更新知识库统计
        kb.doc_count = kb.documents.count()
        kb.vector_count = sum(d.chunks.count() for d in kb.documents.all())
        kb.save(update_fields=["doc_count", "vector_count", "update_time"])

        # P1 增强：使 BM25 索引缓存失效，下次检索时自动重建
        try:
            from .bm25_retriever import invalidate_bm25_index
            invalidate_bm25_index(str(kb.id))
        except Exception:
            pass

        logger.info(f"文档摄入完成: {doc.title} ({len(chunks)} 个分块)")
        return {
            "document_id": str(doc.id),
            "chunk_count": len(chunks),
            "status": "completed",
        }

    except Exception as e:
        logger.error(f"文档摄入失败: {e}")
        doc.status = "failed"
        doc.error_message = str(e)
        doc.save(update_fields=["status", "error_message", "update_time"])
        return {"error": str(e)}


def delete_document_from_knowledge_base(document_id: str) -> bool:
    """从知识库中删除文档及其向量"""
    from apps.tools.knowledge.models import KnowledgeDocument, KnowledgeBase

    try:
        doc = KnowledgeDocument.objects.get(id=document_id)
        kb = doc.knowledge_base
        namespace = str(kb.id)

        # 删除向量
        vector_ids = list(doc.chunks.values_list("vector_id", flat=True))
        if vector_ids:
            vector_store = get_vector_store()
            vector_store.delete_vectors(namespace, vector_ids)

        # 删除文档（级联删除 chunks）
        doc.delete()

        # 更新知识库统计
        kb.doc_count = kb.documents.count()
        kb.vector_count = sum(d.chunks.count() for d in kb.documents.all())
        kb.save(update_fields=["doc_count", "vector_count", "update_time"])

        # P1 增强：使 BM25 索引缓存失效
        try:
            from .bm25_retriever import invalidate_bm25_index
            invalidate_bm25_index(str(kb.id))
        except Exception:
            pass

        return True
    except Exception as e:
        logger.error(f"删除文档失败: {e}")
        return False
