# -*- coding: utf-8 -*-

import os
import hashlib
from django.db import models
from core.models import CoreModel, table_prefix


def media_file_name(instance, filename):
    h = instance.md5sum
    basename, ext = os.path.splitext(filename)
    return os.path.join("files", h[0:1], h[1:2], h + ext.lower())


class OfflineDocument(CoreModel):
    name = models.CharField(null=True, blank=True, max_length=50, verbose_name="名称")
    file = models.FileField(upload_to=media_file_name)
    size = models.IntegerField(default=0, verbose_name="文件大小")
    md5sum = models.CharField(blank=True, max_length=36, verbose_name="文件md5")
    folder = models.ForeignKey(
        'dms.DocumentFolder', null=True, blank=True,
        on_delete=models.SET_NULL, related_name='offline_documents',
        verbose_name="所属目录", db_constraint=False,
    )
    file_type = models.CharField(max_length=20, blank=True, default='', verbose_name="文件类型")
    description = models.TextField(blank=True, default='', verbose_name="文件描述")
    content_text = models.TextField(blank=True, default='', verbose_name="提取的文本内容")
    parse_status = models.CharField(
        max_length=20, default='pending',
        choices=[
            ('pending', '待解析'), ('processing', '解析中'),
            ('completed', '已完成'), ('failed', '解析失败'),
        ],
        verbose_name="解析状态"
    )

    def save(self, *args, **kwargs):
        if not self.md5sum:  # file is new
            md5 = hashlib.md5()
            for chunk in self.file.chunks():
                md5.update(chunk)
            self.md5sum = md5.hexdigest()
        # 自动推断文件类型
        if not self.file_type and self.name:
            _, ext = os.path.splitext(self.name)
            self.file_type = ext.lstrip('.').lower()
        super(OfflineDocument, self).save(*args, **kwargs)

    class Meta:
        db_table = table_prefix + "system_offline_document"
        verbose_name = "离线文件"
        verbose_name_plural = verbose_name
        ordering = ("-create_time",)
