# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix


class DocumentFolder(CoreModel):
    """文档目录"""

    name = models.CharField(max_length=200, verbose_name="目录名称")
    parent = models.ForeignKey(
        'self', null=True, blank=True, on_delete=models.CASCADE,
        related_name='children', verbose_name="父目录"
    )
    folder_type = models.CharField(
        max_length=20,
        choices=[('online', '在线文档'), ('offline', '离线文档')],
        verbose_name="目录类型"
    )
    project = models.ForeignKey(
        'pms.Product', null=True, blank=True,
        on_delete=models.SET_NULL, verbose_name="所属项目",
        db_constraint=False,
    )
    icon = models.CharField(max_length=50, blank=True, default='', verbose_name="图标")
    is_public = models.BooleanField(default=True, verbose_name="是否公开")

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "dms_document_folder"
        verbose_name = '文档目录'
        verbose_name_plural = verbose_name
        ordering = ('sort', 'id')


from apps.dms.online.models import *
from apps.dms.offline.models import *