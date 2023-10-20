# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix

class WhiteList(CoreModel):
    url = models.CharField(
        max_length=200,
        help_text="url地址",
        verbose_name="url"
    )
    METHOD_CHOICES = (
        (0, "GET"),
        (1, "POST"),
        (2, "PUT"),
        (3, "DELETE"),
    )
    method = models.IntegerField(
        null=True,
        blank=True,
        default=0,
        verbose_name="接口请求方法",
        help_text="接口请求方法"
    )
    enable_datasource = models.BooleanField(
        blank=True,
        default=True,
        verbose_name="激活数据权限",
        help_text="激活数据权限"
    )

    class Meta:
        db_table = table_prefix + "system_whitelist"
        verbose_name = '接口白名单'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)
