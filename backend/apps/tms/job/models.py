# -*- coding: utf-8 -*-

from django.db import models, transaction
from core.models import CoreModel, table_prefix
from django.utils.translation import gettext_lazy as _


class Job(CoreModel):
    """任务管理"""
    product = models.ForeignKey(
        to='pms.Product',
        related_name="job_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="被测产品"
    )
    owner = models.ForeignKey(
        to='sys.Users',
        related_name="job_owner_set",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人"
    )
    env = models.ForeignKey(
        to='oms.Env',
        related_name="job_set",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="测试环境"
    )
    tcs = models.ManyToManyField(
        to='tms.TestCase',
        related_name="job_set",
        db_constraint=False,
        verbose_name='关联用例'
    )
    runners = models.ManyToManyField(
        to='oms.Runner',
        related_name="job_set",
        db_constraint=False,
        verbose_name="执行机"
    )
    name = models.CharField(
        max_length=128,
        null=True,
        blank=True,
        verbose_name="任务名称"
    )
    type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="任务类型"
    )
    tag = models.CharField(
        max_length=50,
        default="0",
        verbose_name="标签"
    )
    policy = models.CharField(
        max_length=50,
        default="0",
        verbose_name="执行策略"
    )
    level = models.CharField(
        max_length=50,
        default="0",
        verbose_name="操作级别"
    )
    script = models.TextField(
        null=True,
        blank=True,
        verbose_name="执行脚本"
    )
    percentage = models.IntegerField(
        default=0,
        verbose_name="任务进度"
    )
    cron = models.CharField(
        max_length=256,
        null=True,
        blank=True,
        verbose_name="cron表达式"
    )
    executor = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        help_text="执行人"
    )
    run_time = models.DateTimeField(
        null=True,
        blank=True,
        help_text="启动时间"
    )
    finished = models.DateTimeField(
        null=True,
        blank=True,
        help_text="完成时间"
    )
    detail = models.TextField(
        null=True,
        blank=True,
        verbose_name="详细日志"
    )

    @property
    def enabled_runners(self):
        """
        返回执行机机列表
        """
        enabled_runners = []
        runners = self.runners.all()
        for runner in runners:
            if (runner.enable == '0'):
                enabled_runners.append({
                    'ip': runner.ip,
                    'os': runner.os,
                    'type': runner.type,
                    'username': runner.username,
                    'password': runner.password
                })
        return enabled_runners

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "tms_job"
        verbose_name = '任务管理'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)
