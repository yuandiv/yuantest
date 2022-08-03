# -*- coding: utf-8 -*-

from django.db import models
from api.utils.models import CoreModel, table_prefix

class Online(CoreModel):
    browser = models.CharField(max_length=64, verbose_name="浏览器", help_text="浏览器")
    os = models.CharField(max_length=64, verbose_name="操作系统", help_text="操作系统")
    ipaddr = models.CharField(max_length=64, verbose_name="登录IP", help_text="登录IP")
    location = models.TextField(null=True, blank=True, verbose_name="登录地点", help_text="登录地点")

    class Meta:
        db_table = table_prefix + "monitor_online"
        verbose_name = '监控在线用户表'
        verbose_name_plural = verbose_name
        ordering = ('id',)