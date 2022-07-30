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

class Job(CoreModel):
    name = models.CharField(max_length=128, default='', verbose_name="任务名称", help_text="任务名称")
    group = models.CharField(max_length=128, verbose_name="任务组名", help_text="任务组名")
    concurrent = models.CharField(max_length=64, verbose_name="任务组名", help_text="任务组名")
    cronExpression = models.TextField(null=True, blank=True, verbose_name="corn执行表达式", help_text="corn执行表达式")
    invokeTarget = models.CharField(max_length=256, verbose_name="调用目标字符串", help_text="调用目标字符串")
    misfirePolicy = models.CharField(max_length=64, verbose_name="执行策略", help_text="执行策略")
    nextValidTime = models.DateTimeField(auto_now_add=True, null=True, blank=True, help_text="下次生效时间",verbose_name="下次生效时间")

    class Meta:
        db_table = table_prefix + "monitor_job"
        verbose_name = '监控定时任务表'
        verbose_name_plural = verbose_name
        ordering = ('id',)

class JobLog(CoreModel):
    job = models.ForeignKey(to='Job', on_delete=models.CASCADE, db_constraint=False, verbose_name="定时任务", help_text="定时任务")

    class Meta:
        db_table = table_prefix + "monitor_job_log"
        verbose_name = '监控定时任务表'
        verbose_name_plural = verbose_name
        ordering = ('id',)