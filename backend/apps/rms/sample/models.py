# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
import reversion

"""样本管理"""

class Sample(CoreModel):
    name = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="名称",
        help_text="名称"
    )
    type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="样本类型",
        help_text="样本类型"
    )
    percentage = models.IntegerField(
        default=0,
        verbose_name="分析进度",
        help_text="分析进度"
    )
    run_time = models.DateTimeField(
        null=True,
        blank=True,
        help_text="启动时间",
        verbose_name="启动时间"
    )
    finished = models.DateTimeField(
        null=True,
        blank=True,
        help_text="完成时间",
        verbose_name="完成时间"
    )
    files = models.ManyToManyField(
        to='sys.FileList',
        related_name="rms_sample_filelist",
        db_constraint=False,
        verbose_name="文件列表"
    )
    class Meta:
        db_table = table_prefix + 'rms_sample'
        verbose_name = '样本管理'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)