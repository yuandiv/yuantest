# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
from django.utils.translation import gettext_lazy as _

class JobLog(CoreModel):
    job = models.ForeignKey(
        null=True,
        blank=True,
        to='tms.Job',
        related_name="tms_jl_job",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="任务日志",
        help_text="任务日志"
    )
    job_execution = models.ForeignKey(
        null=True,
        blank=True,
        to='tms.JobExecution',
        related_name="tms_jl_jobexe",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="执行日志",
        help_text="执行日志"
    )
    testcase = models.ForeignKey(
        to='tms.TestCase',
        related_name="tms_jl_tc",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="关联用例",
        help_text="关联用例"
    )
    product = models.ForeignKey(
        to='pms.Product',
        related_name="tms_jl_pro",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="所属产品",
        help_text="所属产品"
    )
    module = models.ForeignKey(
        to='pms.Module',
        related_name="tms_jl_mod",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="所属模块",
        help_text="所属模块"
    )
    number = models.CharField(
        max_length=256,
        verbose_name="用例编号",
        help_text="用例编号"
    )
    name = models.CharField(
        max_length=256,
        null=True,
        blank=True,
        verbose_name="用例名称",
        help_text="用例名称"
    )
    level = models.CharField(
        max_length=50,
        default='0',
        verbose_name="用例级别",
        help_text="用例级别"
    )
    type = models.CharField(
        max_length=50,
        default='0',
        verbose_name="用例类型",
        help_text="用例类型"
    )
    stage = models.CharField(
        max_length=50,
        default='0',
        verbose_name="适用阶段",
        help_text="适用阶段"
    )
    isauto = models.CharField(
        max_length=50,
        default='Y',
        verbose_name="是否可自动化",
        help_text="是否可自动化"
    )
    precondition = models.TextField(
        null=True,
        blank=True,
        verbose_name="预置条件",
        help_text="预置条件"
    )
    steps = models.JSONField(
        default=dict,
        verbose_name="操作步骤",
        help_text="操作步骤"
    )
    detail = models.TextField(
        null=True,
        blank=True,
        verbose_name="详细日志",
        help_text="详细日志"
    )
    run_time = models.DateTimeField(
        null=True,
        blank=True,
        db_index=True,
        help_text="开始时间",
        verbose_name="开始时间"
    )
    finished = models.DateTimeField(
        null=True,
        blank=True,
        db_index=True,
        help_text="结束时间",
        verbose_name="结束时间"
    )
    analysis = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="分析结论",
        help_text="分析结论"
    )
    executor = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        help_text="执行人",
        verbose_name="执行人"
    )
    analyser = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        help_text="分析人",
        verbose_name="分析人"
    )

    def __str__(self) -> str:
        return '%s(%s)' % (self.job, self.job_execution)
    
    class Meta:
        db_table = table_prefix + "tms_joblog"
        verbose_name = '执行日志'
        verbose_name_plural = verbose_name
        ordering = ('create_time',)
