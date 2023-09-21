# -*- coding: utf-8 -*-

from time import time
from django.db import models, transaction
from core.models import CoreModel, table_prefix
from django.db.models import UniqueConstraint
from django.utils import timezone
from django.utils.translation import gettext_lazy as _
from datetime import timedelta, datetime
import reversion


"""测试用例管理"""


@reversion.register()
class TestCase(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="tms_tc_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品",
        help_text="所属产品"
    )
    module = models.ForeignKey(
        to='pms.Module',
        related_name="tms_tc_mod",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属模块",
        help_text="所属模块"
    )
    number = models.CharField(
        unique=True,
        max_length=256,
        verbose_name="用例编号",
        help_text="用例编号"
    )
    name = models.CharField(
        max_length=256,
        verbose_name="用例名称",
        help_text="用例名称"
    )
    reqs = models.ManyToManyField(
        to='pms.Requirement',
        related_name="tms_tc_reqs",
        db_constraint=False,
        verbose_name="关联需求",
        help_text="关联需求"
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

    def __str__(self) -> str:
        return self.number

    class Meta:
        db_table = table_prefix + "tms_testcase"
        verbose_name = '用例管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


def timestamp_bug():
    return 'BUG' + str(round(time()*100000))


"""产品缺陷管理"""


@reversion.register()
class Bug(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="tms_bug_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息",
        help_text="产品信息")
    module = models.ForeignKey(
        to='pms.Module',
        related_name="tms_bug_mod",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父模块",
        help_text="父模块"
    )
    version = models.ForeignKey(
        to='pms.Version',
        related_name="tms_bug_ver",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="影响版本",
        help_text="影响版本"
    )
    tcs = models.ManyToManyField(
        to='TestCase',
        related_name="tms_bug_tcs",
        db_constraint=False,
        verbose_name='关联用例',
        help_text="关联用例"
    )
    towner = models.ForeignKey(
        to='sys.Users',
        related_name="tms_bug_towner",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="测试负责人",
        help_text="测试负责人"
    )
    downer = models.ForeignKey(
        to='sys.Users',
        related_name="tms_bug_downer",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="开发负责人",
        help_text="开发负责人"
    )
    number = models.CharField(
        unique=True,
        max_length=128,
        default=timestamp_bug,
        verbose_name="缺陷编号",
        help_text="缺陷编号"
    )
    is_online = models.CharField(
        max_length=50,
        default="N",
        verbose_name="是否线上缺陷",
        help_text="是否线上缺陷"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="缺陷名称",
        help_text="缺陷名称"
    )
    tags = models.CharField(
        max_length=50,
        default="0",
        verbose_name="标签",
        help_text="标签"
    )
    type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="缺陷类型",
        help_text="缺陷类型"
    )
    priority = models.CharField(
        max_length=50,
        default="0",
        verbose_name="优先级",
        help_text="优先级"
    )
    gravity = models.CharField(
        max_length=50,
        default="0",
        verbose_name="严重性",
        help_text="严重性"
    )
    finished_expect = models.DateTimeField(
        help_text="期望关闭时间",
        null=True,
        blank=True,
        verbose_name="期望关闭时间"
    )
    finished = models.DateTimeField(
        null=True,
        blank=True,
        help_text="实际关闭时间",
        verbose_name="实际关闭时间"
    )
    desc = models.TextField(
        verbose_name="缺陷描述",
        help_text="缺陷描述"
    )

    class Meta:
        db_table = table_prefix + "tms_bug"
        verbose_name = '缺陷管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

    def __str__(self) -> str:
        return self.number


"""任务管理"""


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
        to='TestCase',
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


"""执行任务管理"""


class JobExecutionManager(models.Manager):
    def delete_old_job_executions(self, max_age: int):
        """
        Delete old job executions from the database.

        :param max_age: The maximum age (in seconds). Executions that are older
        than this will be deleted.
        """
        self.filter(run_time__lte=timezone.now() -
                    timedelta(seconds=max_age)).delete()


class JobExecution(CoreModel):

    job = models.ForeignKey(
        Job,
        on_delete=models.CASCADE,
        verbose_name="所属任务",
        help_text="所属任务",
    )

    run_time = models.DateTimeField(
        db_index=True,
        verbose_name="开始时间",
        help_text="开始时间",
    )

    finished = models.DateTimeField(
        db_index=True,
        default=None,
        null=True,
        verbose_name="结束时间",
        help_text="结束时间",
    )

    detail = models.TextField(
        null=True,
        blank=True,
        verbose_name="详细日志",
        help_text="详细日志"
    )

    objects = JobExecutionManager()

    def __str__(self):
        return f"{self.id}: job '{self.job_id}' ({self.status})"

    class Meta:
        db_table = table_prefix + "tms_job_executions"
        verbose_name = '任务管理'
        ordering = ("-run_time",)
        constraints = [
            UniqueConstraint(
                fields=["job_id", "run_time"], name="unique_job_executions"
            )
        ]


"""测试任务执行日志管理"""


class JobLog(CoreModel):
    job = models.ForeignKey(
        null=True,
        blank=True,
        to='Job',
        related_name="tms_jl_job",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="任务日志",
        help_text="任务日志"
    )
    job_execution = models.ForeignKey(
        null=True,
        blank=True,
        to='JobExecution',
        related_name="tms_jl_jobexe",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="执行日志",
        help_text="执行日志"
    )
    testcase = models.ForeignKey(
        to='TestCase',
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
        max_length=50,
        default='0',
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
        verbose_name = '执行用例'
        verbose_name_plural = verbose_name
        ordering = ('run_time',)
