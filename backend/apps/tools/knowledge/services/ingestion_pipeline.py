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
    extract_from_online_document,
    extract_from_offline_document,
    extract_from_url,
    extract_from_text,
)

logger = logging.getLogger(__name__)


async def ingest_document(
    knowledge_base_id: str,
    source_type: str,
    source_id: Optional[str] = None,
    url: Optional[str] = None,
    title: Optional[str] = None,
    text: Optional[str] = None,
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
    if source_type == "online" and source_id:
        result = await extract_from_online_document(source_id)
    elif source_type == "offline" and source_id:
        result = await extract_from_offline_document(source_id)
    elif source_type == "url" and url:
        result = await extract_from_url(url)
    elif source_type == "text" and title and text:
        result = await extract_from_text(title, text)
    else:
        return {"error": "参数不完整"}

    if "error" in result:
        return result

    # 创建/更新 KnowledgeDocument
    doc, created = KnowledgeDocument.objects.update_or_create(
        knowledge_base=kb,
        source_type=source_type,
        source_id=source_id,
        defaults={
            "title": result["title"],
            "content": result["content"],
            "word_count": len(result["content"]),
            "token_count": estimate_token_count(result["content"]),
            "status": "processing",
            "error_message": "",
        }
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
        embedding_service = EmbeddingService({
            "api_url": kb.embedding_api_url,
            "api_key": kb.embedding_api_key,
            "embedding_model": kb.embedding_model,
            "embedding_dimensions": kb.embedding_dimensions,
        })

        embeddings = await embedding_service.embed_texts(chunks)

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
                    "source_id": str(source_id) if source_id else "",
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
        success = await vector_store.add_vectors(namespace, vectors)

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


async def delete_document_from_knowledge_base(document_id: str) -> bool:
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
            await vector_store.delete_vectors(namespace, vector_ids)

        # 删除文档（级联删除 chunks）
        doc.delete()

        # 更新知识库统计
        kb.doc_count = kb.documents.count()
        kb.vector_count = sum(d.chunks.count() for d in kb.documents.all())
        kb.save(update_fields=["doc_count", "vector_count", "update_time"])

        return True
    except Exception as e:
        logger.error(f"删除文档失败: {e}")
        return False
