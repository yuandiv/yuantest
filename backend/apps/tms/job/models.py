# -*- coding: utf-8 -*-

from django.db import models, transaction
from core.models import CoreModel, table_prefix
from django.utils.translation import gettext_lazy as _

class Job(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="tms_job_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="被测产品",
        help_text="被测产品"
    )
    owner = models.ForeignKey(
        to='sys.Users',
        related_name="tms_job_owner",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
    )
    tcs = models.ManyToManyField(
        to='tms.TestCase',
        related_name="tms_job_tcs",
        verbose_name='关联用例',
        db_constraint=False,
        help_text="关联用例"
    )
    name = models.CharField(
        max_length=128,
        null=True,
        blank=True,
        verbose_name="任务名称",
        help_text="任务名称"
    )
    type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="任务类型",
        help_text="任务类型"
    )
    scene = models.CharField(
        max_length=50,
        default="0",
        verbose_name="测试场景",
        help_text="测试场景"
    )
    tag = models.CharField(
        max_length=50,
        default="0",
        verbose_name="标签",
        help_text="标签"
    )
    policy = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="执行策略",
        help_text="执行策略"
    )
    percentage = models.IntegerField(
        default=0,
        verbose_name="任务进度",
        help_text="任务进度"
    )
    prescript = models.TextField(
        null=True,
        blank=True,
        verbose_name="前置脚本",
        help_text="前置脚本"
    )
    postscript = models.TextField(
        null=True,
        blank=True,
        verbose_name="后置脚本",
        help_text="后置脚本"
    )
    cron = models.CharField(
        max_length=256,
        null=True,
        blank=True,
        verbose_name="cron表达式",
        help_text="cron表达式"
    )
    executor = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        help_text="执行人",
        verbose_name="执行人"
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
        verbose_name="详细日志",
        help_text="详细日志"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "tms_job"
        verbose_name = '日志管理'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)