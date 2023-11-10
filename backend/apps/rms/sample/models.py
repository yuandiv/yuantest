# -*- coding: utf-8 -*-

# -*- coding: utf-8 -*-

import os
import hashlib
from django.db import models
from core.models import CoreModel, table_prefix


def media_file_name(instance, filename):
    h = instance.md5sum
    basename, ext = os.path.splitext(filename)
    return os.path.join('files', h[0:1], h[1:2], h + ext.lower())

class SampleJob(CoreModel):
    """样本分析任务"""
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
    detail = models.TextField(
        null=True,
        blank=True,
        verbose_name="详细日志"
    )
    class Meta:
        db_table = table_prefix + 'rms_sample_job'
        verbose_name = '样本分析'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)


class SampleFile(CoreModel):
    """样本文件"""
    name = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="名称",
        help_text="名称"
    )
    url = models.FileField(
        upload_to=media_file_name
    )
    size = models.IntegerField(
        default=0,
        verbose_name="文件大小",
        help_text="文件大小"
    )
    md5sum = models.CharField(
        blank=True,
        max_length=36,
        verbose_name="文件md5",
        help_text="文件md5"
    )
    job = models.ForeignKey(
        null=True,
        blank=True,
        to='SampleJob',
        related_name="sample_file_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="样本名称"
    )

    def save(self, *args, **kwargs):
        if not self.md5sum:  # file is new
            md5 = hashlib.md5()
            for chunk in self.url.chunks():
                md5.update(chunk)
            self.md5sum = md5.hexdigest()
        super(SampleFile, self).save(*args, **kwargs)

    class Meta:
        db_table = table_prefix + 'rms_sample_file'
        verbose_name = '样本文件管理'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)