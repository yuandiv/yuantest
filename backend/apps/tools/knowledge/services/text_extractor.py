# -*- coding: utf-8 -*-
"""
文本提取器
从不同来源提取文本内容
"""

import logging

logger = logging.getLogger(__name__)


async def extract_from_online_document(document_id: str) -> dict:
    """从在线文档提取文本"""
    from apps.dms.online.models import OnlineDocument
    from apps.dms.services.file_parser import strip_html

    try:
        doc = OnlineDocument.objects.get(id=document_id)
    except OnlineDocument.DoesNotExist:
        return {"error": f"在线文档不存在: {document_id}"}

    # 在线文档 content 为富文本 HTML，需转为纯文本
    text = strip_html(doc.content) if doc.content else ""
    return {
        "title": doc.title,
        "content": text,
        "source_type": "online",
        "source_id": doc.id,
    }


async def extract_from_offline_document(document_id: str) -> dict:
    """从离线文档提取文本"""
    from apps.dms.offline.models import OfflineDocument
    from apps.dms.services.file_parser import parse_file

    try:
        doc = OfflineDocument.objects.get(id=document_id)
    except OfflineDocument.DoesNotExist:
        return {"error": f"离线文档不存在: {document_id}"}

    # 如果已有提取的文本，直接使用
    if doc.content_text:
        text = doc.content_text
    else:
        # 尝试实时解析
        try:
            text = parse_file(doc.file.path)
        except Exception as e:
            return {"error": f"文件解析失败: {e}"}

    return {
        "title": doc.name or "未命名文件",
        "content": text,
        "source_type": "offline",
        "source_id": doc.id,
    }


async def extract_from_url(url: str) -> dict:
    """从 URL 提取网页文本"""
    import httpx
    from apps.dms.services.file_parser import strip_html

    try:
        async with httpx.AsyncClient(timeout=httpx.Timeout(30.0), follow_redirects=True) as client:
            response = await client.get(url)
            response.raise_for_status()
            html = response.text
    except Exception as e:
        return {"error": f"URL 获取失败: {e}"}

    text = strip_html(html)
    return {
        "title": url,
        "content": text,
        "source_type": "url",
        "source_id": None,
    }


async def extract_from_text(title: str, text: str) -> dict:
    """从纯文本提取"""
    return {
        "title": title,
        "content": text,
        "source_type": "text",
        "source_id": None,
    }
