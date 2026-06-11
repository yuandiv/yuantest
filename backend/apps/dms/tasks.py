# -*- coding: utf-8 -*-

import logging
from celery import shared_task

logger = logging.getLogger(__name__)


@shared_task(bind=True, max_retries=3, default_retry_delay=30)
def parse_offline_document(self, document_id: str):
    """
    异步解析离线文档，提取文本内容
    """
    from apps.dms.offline.models import OfflineDocument
    from apps.dms.services.file_parser import parse_file

    try:
        doc = OfflineDocument.objects.get(id=document_id)
    except OfflineDocument.DoesNotExist:
        logger.error(f"离线文档不存在: {document_id}")
        return

    doc.parse_status = 'processing'
    doc.save(update_fields=['parse_status', 'update_time'])

    try:
        file_path = doc.file.path
        text = parse_file(file_path)
        doc.content_text = text
        doc.parse_status = 'completed'
        doc.save(update_fields=['content_text', 'parse_status', 'update_time'])
        logger.info(f"文档解析完成: {doc.name} (提取 {len(text)} 字符)")
    except Exception as e:
        logger.error(f"文档解析失败: {doc.name} - {e}")
        doc.parse_status = 'failed'
        doc.save(update_fields=['parse_status', 'update_time'])
        raise self.retry(exc=e)
