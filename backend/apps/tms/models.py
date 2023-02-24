# -*- coding: utf-8 -*-

from time import time
from django.db import models, transaction
from core.models import CoreModel, HistoricalRecords, table_prefix
from django.db.models import UniqueConstraint
from django.utils import timezone
from django.utils.translation import gettext_lazy as _
from datetime import timedelta, datetime
from apps.tms.job.scheduler import util
from apps.tms.job.scheduler.util import get_django_internal_datetime

"""测试需求对象"""


class Requirement(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="pms_req_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息",
        help_text="产品信息"
    )
    module = models.ForeignKey(
        to='pms.Module',
        related_name="pms_req_mod",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="模块信息",
        help_text="模块信息"
    )
    reqs = models.ManyToManyField(
        blank=True,
        to='Requirement',
        related_name="tms_req_reqs",
        db_constraint=False,
        verbose_name='关联需求',
        help_text="关联需求"
    )
    tcs = models.ManyToManyField(
        blank=True,
        to='TestCase',
        related_name="tms_req_tcs",
        db_constraint=False,
        verbose_name="关联用例",
        help_text="关联用例"
    )
    bugs = models.ManyToManyField(
        blank=True,
        to='Bug',
        related_name="tms_req_bugs",
        db_constraint=False,
        verbose_name="关联缺陷",
        help_text="关联缺陷"
    )
    owner = models.ForeignKey(
        to='sys.Users',
        related_name="pms_req_owner",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
    )
    reviewers = models.ManyToManyField(
        to='sys.Users',
        related_name="pms_req_reviewer",
        db_constraint=False,
        verbose_name="评审人",
        help_text="评审人"
    )
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='Requirement',
        related_name="pms_req_parent",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父需求",
        help_text="父需求"
    )
    closed_by = models.ForeignKey(
        null=True,
        blank=True,
        to='sys.Users',
        related_name="pms_req_closed_by",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="关闭人",
        help_text="关闭人"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="需求名称",
        help_text="需求名称"
    )
    come_from = models.CharField(
        max_length=50,
        default="0",
        verbose_name="需求来源",
        help_text="需求来源"
    )
    type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="需求类型",
        help_text="需求类型"
    )
    priority = models.CharField(
        max_length=50,
        default="0",
        verbose_name="优先级",
        help_text="优先级"
    )
    closed_type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="需求关闭类型",
        help_text="需求关闭类型"
    )
    desc = models.TextField(
        verbose_name="需求描述",
        help_text="需求描述"
    )
    criteria = models.TextField(
        verbose_name="验收标准",
        help_text="验收标准"
    )
    history = HistoricalRecords(
        m2m_fields=[tcs, bugs, reqs, reviewers])

    class Meta:
        unique_together = (('product', 'name'))
        db_table = table_prefix + "tms_requirement"
        verbose_name = '需求管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

    def __str__(self) -> str:
        return self.name


"""测试用例管理"""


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
    bugs = models.ManyToManyField(
        to='Bug',
        related_name="tms_tc_bugs",
        blank=True,
        verbose_name='关联缺陷',
        db_constraint=False,
        help_text="关联缺陷"
    )
    reqs = models.ManyToManyField(
        to='Requirement',
        related_name="tms_tc_reqs",
        blank=True,
        verbose_name='关联需求',
        db_constraint=False,
        help_text="关联需求"
    )
    tcs = models.ManyToManyField(
        to='TestCase',
        related_name="tms_tc_tcs",
        blank=True,
        verbose_name='关联用例',
        db_constraint=False,
        help_text="关联用例"
    )
    number = models.CharField(
        unique=True,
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
    history = HistoricalRecords(
        m2m_fields=[bugs, reqs, tcs])

    def __str__(self) -> str:
        return self.number

    class Meta:
        db_table = table_prefix + "tms_testcase"
        verbose_name = '用例管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


# class TestStep(CoreModel):
#     name = models.CharField(
#         null=True,
#         blank=True,
#         max_length=256,
#         verbose_name="步骤描述",
#         help_text="步骤描述"
#     )
#     expect = models.TextField(
#         null=True,
#         blank=True,
#         verbose_name="预期结果",
#         help_text="预期结果"
#     )
#     testcase  = models.ManyToManyField(
#         to='TestCase',
#         blank=True,
#         related_name="tms_bug_reqs",
#         db_constraint=False,
#         verbose_name="关联用例",
#         help_text="关联用例")
#     def __str__(self) -> str:
#         return self.name

#     class Meta:
#         db_table = table_prefix + "tms_teststep"
#         verbose_name = '用例步骤'
#         verbose_name_plural = verbose_name
#         ordering = ('-update_time',)


def timestamp_bug():
    return 'BUG' + str(round(time()*100000))


"""产品缺陷管理"""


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
    reqs = models.ManyToManyField(
        to='Requirement',
        blank=True,
        related_name="tms_bug_reqs",
        db_constraint=False,
        verbose_name="关联需求",
        help_text="关联需求"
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
    history = HistoricalRecords(
        m2m_fields=[reqs, tcs])

    class Meta:
        db_table = table_prefix + "tms_bug"
        verbose_name = '缺陷管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

    def __str__(self) -> str:
        return self.number


"""执行任务管理"""


class Job(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="tms_job_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="被测产品",
        help_text="被测产品"
    )
    dut = models.ForeignKey(
        to='oms.Device',
        related_name="tms_job_dut",
        on_delete=models.PROTECT,
        verbose_name="被测设备",
        db_constraint=False,
        help_text="被测设备"
    )
    env = models.ForeignKey(
        to='oms.Device',
        related_name="tms_job_env",
        on_delete=models.PROTECT,
        verbose_name="执行环境",
        db_constraint=False,
        help_text="执行环境"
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
    group = models.CharField(
        max_length=50,
        default="0",
        verbose_name="任务分组",
        help_text="任务分组"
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
    script = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="执行脚本",
        help_text="执行脚本"
    )
    cron = models.CharField(
        max_length=256,
        null=True,
        blank=True,
        verbose_name="cron表达式",
        help_text="cron表达式"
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
        ordering = ('-update_time',)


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
    duration = models.DecimalField(
        max_digits=15,
        decimal_places=2,
        default=None,
        null=True,
        help_text=_("Total run time of this job (in seconds)."),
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
        verbose_name="结果分析",
        help_text="结果分析"
    )

    def __str__(self) -> str:
        return '%s(%s)' % (self.job, self.job_execution)

    @classmethod
    @util.retry_on_db_operational_error
    def atomic_update_or_create(
        cls,
        lock,
        job_id: str,
        job_execution_id: str,
        testcase_id: str,
        product_id: str,
        module_id: str,
        number: str,
        name: str,
        level: str,
        type: str,
        stage: str,
        isauto: str,
        precondition: str,
        steps: object,
        status: str,
        detail: str = None,
    ) -> "JobLog":
        """
        Uses an APScheduler lock to ensure that only one database entry can be created / updated at a time.

        This keeps django_apscheduler in sync with APScheduler and maintains a 1:1 mapping between APScheduler events
        that are triggered and the corresponding DjangoJobExecution model instances that are persisted to the database.
        :param lock: The lock to use when updating the database - probably obtained by calling _scheduler._create_lock()
        :param job_id: The ID to the APScheduler job that this job execution is for.
        :param run_time: The scheduler runtime for this job execution.
        :param status: The new status for ths job execution.
        :param exception: Details of any exceptions that need to be logged.
        :param traceback: Traceback of any exceptions that occurred while executing the job.
        :return: The ID of the newly created or updated DjangoJobExecution.
        """

        # Ensure that only one update / create can be processed at a time, staying in sync with corresponding
        # scheduler.
        with lock:
            # Convert all datetimes to internal Django format before doing calculations and persisting in the database.
            # run_time = get_django_internal_datetime(run_time)

            # finished = get_django_internal_datetime(timezone.now())
            # duration = (finished - run_time).total_seconds()

            try:
                with transaction.atomic():
                    job_log = JobLog.objects.select_for_update().get(
                        job_id=job_id, job_execution_id=job_execution_id
                    )
                    # job_log.finished = finished
                    # job_log.duration = duration
                    # job_log.status = status
                    job_log.save()

            except JobLog.DoesNotExist:
                # Execution was not created by a 'submit' previously - do so now
                job_log = JobLog.objects.create(
                    job_id=job_id,
                    job_execution_id=job_execution_id,
                    testcase_id=testcase_id,
                    product_id=product_id,
                    module_id=module_id,
                    number=number,
                    name=name,
                    level=level,
                    type=type,
                    stage=stage,
                    isauto=isauto,
                    precondition=precondition,
                    steps=steps,
                    status=status,
                    # run_time=run_time,
                    # duration=duration,
                    # finished=finished,
                    # exception=exception,
                    # traceback=traceback,
                )

        return job_log

    class Meta:
        db_table = table_prefix + "tms_joblog"
        verbose_name = '执行用例'
        verbose_name_plural = verbose_name
        ordering = ('-run_time',)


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
    NORUN = '0'
    INIT = '1'
    RUNING = '2'
    SUCCESS = '3'
    FAILED = '4'
    BLOCK = '5'

    job = models.ForeignKey(
        Job,
        on_delete=models.CASCADE,
        help_text=_("The job that this execution relates to."),
    )

    run_time = models.DateTimeField(
        db_index=True,
        help_text=_("Date and time at which this job was executed."),
    )

    # We store this value in the DB even though it can be calculated as `finished - run_time`. This allows quick
    # calculation of average durations directly in the database later on.
    duration = models.DecimalField(
        max_digits=15,
        decimal_places=2,
        default=None,
        null=True,
        help_text=_("Total run time of this job (in seconds)."),
    )

    finished = models.DateTimeField(
        db_index=True,
        default=None,
        null=True,
        help_text=_("Date and time  at which this job was finished."),
    )

    exception = models.CharField(
        max_length=1000,
        null=True,
        help_text=_(
            "Details of exception that occurred during job execution (if any)."
        ),
    )

    traceback = models.TextField(
        null=True,
        help_text=_(
            "Traceback of exception that occurred during job execution (if any)."
        ),
    )

    objects = JobExecutionManager()

    @classmethod
    @util.retry_on_db_operational_error
    def atomic_update_or_create(
        cls,
        lock,
        job_id: str,
        run_time: datetime,
        status: str,
        exception: str = None,
        traceback: str = None,
    ) -> "JobExecution":
        """
        Uses an APScheduler lock to ensure that only one database entry can be created / updated at a time.

        This keeps django_apscheduler in sync with APScheduler and maintains a 1:1 mapping between APScheduler events
        that are triggered and the corresponding DjangoJobExecution model instances that are persisted to the database.
        :param lock: The lock to use when updating the database - probably obtained by calling _scheduler._create_lock()
        :param job_id: The ID to the APScheduler job that this job execution is for.
        :param run_time: The scheduler runtime for this job execution.
        :param status: The new status for ths job execution.
        :param exception: Details of any exceptions that need to be logged.
        :param traceback: Traceback of any exceptions that occurred while executing the job.
        :return: The ID of the newly created or updated DjangoJobExecution.
        """

        # Ensure that only one update / create can be processed at a time, staying in sync with corresponding
        # scheduler.
        with lock:
            # Convert all datetimes to internal Django format before doing calculations and persisting in the database.
            run_time = get_django_internal_datetime(run_time)

            finished = get_django_internal_datetime(timezone.now())
            duration = (finished - run_time).total_seconds()

            try:
                with transaction.atomic():
                    job_execution = JobExecution.objects.select_for_update().get(
                        job_id=job_id, run_time=run_time
                    )

                    if status == JobExecution.RUNING:
                        # Ignore 'submission' events for existing job executions. APScheduler does not appear to
                        # guarantee the order in which events are received, and it is not unusual to receive an
                        # `executed` before the corresponding `submitted` event. We just discard `submitted` events
                        # that are received after the job has already been executed.
                        #
                        # If there are any more instances like this then we probably want to implement a full blown
                        # state machine using something like `pytransitions`
                        # See https://github.com/pytransitions/transitions
                        return job_execution

                    job_execution.finished = finished
                    job_execution.duration = duration
                    job_execution.status = status

                    if exception:
                        job_execution.exception = exception

                    if traceback:
                        job_execution.traceback = traceback

                    job_execution.save()

            except JobExecution.DoesNotExist:
                # Execution was not created by a 'submit' previously - do so now
                if status == JobExecution.RUNING:
                    # Don't log durations until after job has been submitted for execution
                    finished = None
                    duration = None

                job_execution = JobExecution.objects.create(
                    job_id=job_id,
                    run_time=run_time,
                    status=status,
                    duration=duration,
                    finished=finished,
                    exception=exception,
                    traceback=traceback,
                )

        return job_execution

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
