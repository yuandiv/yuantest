# -*- coding: utf-8 -*-

import os
import uuid
import hashlib
from django.db import models
from core.models import CoreModel, table_prefix
from application import settings


def media_file_name(instance, filename):
    h = instance.md5sum
    basename, ext = os.path.splitext(filename)
    return os.path.join(settings.MEDIA_ROOT, 'files', h[0:1], h[1:2], h + ext.lower())


class AnalysisJob(CoreModel):
    """数据分析任务"""
    name = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="名称",
        help_text="名称"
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
        db_table = table_prefix + 'tools_analysis_job'
        verbose_name = '数据分析任务'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)


class AnalysisFile(CoreModel):
    """数据分析文件"""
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
        to='AnalysisJob',
        related_name="analysis_file_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="数据分析任务名称"
    )

    def save(self, *args, **kwargs):
        if not self.md5sum:  # file is new
            md5 = hashlib.md5()
            for chunk in self.url.chunks():
                md5.update(chunk)
            self.md5sum = md5.hexdigest()
        super(AnalysisFile, self).save(*args, **kwargs)

    class Meta:
        db_table = table_prefix + 'tools_analysis_file'
        verbose_name = '数据分析文件'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)


class AnalysisInfo(models.Model):
    id = models.UUIDField(
        primary_key=True,
        default=uuid.uuid4,
        editable=False,
        help_text="Id",
        verbose_name="Id"
    )
    index = models.IntegerField(
        default=1,
        verbose_name="序号"
    )
    file = models.ForeignKey(
        null=True,
        blank=True,
        to='tools.AnalysisFile',
        related_name="analysis_info_file",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="数据文件",
    )
    time = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        help_text="时间"
    )
    sip = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        help_text="源IP"
    )
    sport = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        help_text="源端口"
    )
    dip = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        help_text="目的IP"
    )
    dport = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        help_text="目的端口"
    )
    proto = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        help_text="协议名称"
    )
    length = models.IntegerField(
        default=0,
        verbose_name="包长"
    )
    info = models.TextField(
        help_text="详细信息"
    )

    class Meta:
        db_table = table_prefix + 'tools_analysis_info'
        verbose_name = '数据包详情'
        verbose_name_plural = verbose_name
        ordering = ('index',)
