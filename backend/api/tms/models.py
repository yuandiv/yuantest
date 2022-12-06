# -*- coding: utf-8 -*-

from time import time
from django.db import models
from api.utils.models import CoreModel, table_prefix

"""测试计划管理"""
class Plan(CoreModel):
    product = models.ForeignKey(to='pms.Product', related_name="tms_plan_pro", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="父模块", help_text="父模块")
    version = models.ForeignKey(to='pms.Version', related_name="tms_plan_ver", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="父模块", help_text="父模块")
    owner = models.ForeignKey(to='system.Users', related_name="tms_plan_owner", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")
    name = models.CharField(unique=True, max_length=128, verbose_name="任务名称", help_text="任务名称")
    desc = models.CharField(max_length=256, null=True, blank=True, verbose_name="计划描述", help_text="计划描述")
    tcs = models.ManyToManyField(to='TestCase', related_name="tms_plan_tcs", blank=True, db_constraint=False, verbose_name='关联用例', help_text="关联用例")
    percentage = models.IntegerField(default=0, verbose_name="完成进度", help_text="完成进度")
    startTime = models.DateTimeField(null=True, blank=True, help_text="开始时间", verbose_name="开始时间")
    endTime = models.DateTimeField(null=True, blank=True, help_text="结束时间", verbose_name="结束时间")

    class Meta:
        db_table = table_prefix + "tms_plan"
        verbose_name = '测试计划管理表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)

"""测试用例管理"""
class TestCase(CoreModel):
    product = models.ForeignKey(to='pms.Product', related_name="tms_tc_pro", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="所属产品", help_text="所属产品")
    module = models.ForeignKey(to='pms.Module', related_name="tms_tc_mod", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="所属模块", help_text="所属模块")
    field = models.ForeignKey(to='stms.ProtocolField', related_name="tms_tc_field", on_delete=models.DO_NOTHING, db_constraint=False, null=True, blank=True, verbose_name="所属字段", help_text="所属字段")
    bugs = models.ManyToManyField(to='Bug', related_name="tms_tc_bugs", blank=True, verbose_name='关联缺陷', db_constraint=False, help_text="关联缺陷")
    reqs = models.ManyToManyField(to='pms.Requirement', related_name="tms_tc_reqs", blank=True, verbose_name='关联需求', db_constraint=False, help_text="关联需求")
    tcs = models.ManyToManyField(to='TestCase', related_name="tms_tc_tcs", blank=True, verbose_name='关联用例', db_constraint=False, help_text="关联用例")
    number = models.CharField(unique=True, max_length=256, verbose_name="用例编号", help_text="用例编号")
    name = models.CharField(max_length=256, null=True, blank=True, verbose_name="用例名称", help_text="用例名称")
    level = models.CharField(max_length=50, default='0', verbose_name="用例级别", help_text="用例级别")
    type = models.CharField(max_length=50, default='0', verbose_name="用例类型", help_text="用例类型")
    stage = models.CharField(max_length=50, default='0', verbose_name="适用阶段", help_text="适用阶段")
    isauto = models.CharField(max_length=50, default='Y', verbose_name="是否可自动化", help_text="是否可自动化")
    precondition = models.TextField(null=True, blank=True, verbose_name="预置条件", help_text="预置条件")
    steps = models.JSONField(default=dict, verbose_name="操作步骤", help_text="操作步骤")

    class Meta:
        db_table = table_prefix + "tms_testcase"
        verbose_name = '测试用例信息表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)

def timestamp_bug():
    return 'BUG' + str(round(time()*100000))

"""产品缺陷管理"""
class Bug(CoreModel):
    product = models.ForeignKey(to='pms.Product', related_name="tms_bug_pro", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="产品信息", help_text="产品信息")
    module = models.ForeignKey(to='pms.Module', related_name="tms_bug_mod", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="父模块", help_text="父模块")
    impactVer = models.ForeignKey(to='pms.Version', related_name="tms_bug_occur", on_delete=models.DO_NOTHING, db_constraint=False,  verbose_name="影响版本", help_text="影响版本")
    expClosedVer = models.ForeignKey(to='pms.Version', null=True, blank=True, related_name="tms_bug_resolve", on_delete=models.DO_NOTHING, db_constraint=False,  verbose_name="计划修复的版本", help_text="计划修复的版本")
    closedVer = models.ForeignKey(to='pms.Version', null=True, blank=True, related_name="tms_bug_actual", on_delete=models.DO_NOTHING, db_constraint=False,  verbose_name="实际修复的版本", help_text="实际修复的版本")   
    reqs = models.ManyToManyField(to='pms.Requirement', blank=True, related_name="tms_bug_reqs", db_constraint=False, verbose_name="关联需求", help_text="关联需求")
    tcs = models.ManyToManyField(to='TestCase', related_name="tms_bug_tcs", db_constraint=False, verbose_name='关联用例', help_text="关联用例")
    cowner = models.ForeignKey(to='system.Users', related_name="tms_bug_cowner", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="测试负责人", help_text="测试负责人")
    downer = models.ForeignKey(to='system.Users', related_name="tms_bug_downer", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="开发负责人", help_text="开发负责人")
    number = models.CharField(unique=True, max_length=128, default=timestamp_bug, verbose_name="缺陷编号", help_text="缺陷编号")
    isOnline = models.CharField(max_length=50, default="N", verbose_name="是否线上缺陷", help_text="是否线上缺陷") 
    name = models.CharField(max_length=128, verbose_name="缺陷名称", help_text="缺陷名称")
    tags = models.CharField(max_length=50, default="0", verbose_name="标签", help_text="标签")
    type = models.CharField(max_length=50, default="0", verbose_name="缺陷类型", help_text="缺陷类型")
    priority = models.CharField(max_length=50, default="0", verbose_name="优先级", help_text="优先级")
    gravity = models.CharField(max_length=50, default="0", verbose_name="严重性", help_text="严重性")
    expClosedTime = models.DateTimeField(help_text="期望关闭时间", null=True, blank=True, verbose_name="期望关闭时间")
    closedTime = models.DateTimeField(help_text="实际关闭时间", null=True, blank=True, verbose_name="实际关闭时间")
    desc = models.TextField(verbose_name="缺陷描述", help_text="缺陷描述")

    class Meta:
        db_table = table_prefix + "tms_bug"
        verbose_name = '产品缺陷信息表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)

"""测试任务管理"""
class Job(CoreModel):
    product = models.ForeignKey(to='pms.Product', related_name="tms_job_pro", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="被测产品", help_text="被测产品")
    parent = models.ForeignKey(to='Job', related_name="tms_job_parent", on_delete=models.CASCADE, verbose_name="父任务", null=True, blank=True, db_constraint=False, help_text="父任务")
    dut = models.ForeignKey(to='oms.Device', related_name="tms_job_dut", on_delete=models.DO_NOTHING, verbose_name="被测设备", db_constraint=False, help_text="被测设备")
    env = models.ForeignKey(to='oms.Device', related_name="tms_job_env", on_delete=models.DO_NOTHING, verbose_name="执行环境", db_constraint=False, help_text="执行环境")
    owner = models.ForeignKey(to='system.Users', related_name="tms_job_owner", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")    
    tcs = models.ManyToManyField(to='TestCase', related_name="tms_job_tcs", verbose_name='关联用例', db_constraint=False, help_text="关联用例")
    name = models.CharField(unique=True, max_length=128, verbose_name="任务名称", help_text="任务名称")    
    type = models.CharField(max_length=50, default="0", verbose_name="任务类型", help_text="任务类型")
    group = models.CharField(max_length=50, default="0", verbose_name="任务分组", help_text="任务分组")
    tag = models.CharField(max_length=50, default="0", verbose_name="标签", help_text="标签")
    policy = models.CharField(max_length=256, null=True, blank=True, verbose_name="执行策略", help_text="执行策略")
    percentage = models.IntegerField(default=0, verbose_name="任务进度", help_text="任务进度")
    invokeScript = models.CharField(max_length=256, null=True, blank=True, verbose_name="执行脚本", help_text="执行脚本")
    cronExpression = models.CharField(max_length=256, null=True, blank=True, verbose_name="cron表达式", help_text="cron表达式")
    startTime = models.DateTimeField(null=True, blank=True, help_text="启动时间", verbose_name="启动时间")
    endTime = models.DateTimeField(null=True, blank=True, help_text="完成时间", verbose_name="完成时间")

    class Meta:
        db_table = table_prefix + "tms_job"
        verbose_name = '任务管理表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)

def timestamp_log():
    return 'LOG' + str(round(time()*100000))

"""执行日志管理"""
class JobLog(CoreModel):
    job = models.ForeignKey(to='Job', related_name="tms_jl_job", on_delete=models.CASCADE,db_constraint=False, verbose_name="定时任务", help_text="定时任务")
    product = models.ForeignKey(to='pms.Product', related_name="tms_jl_pro", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="被测产品", help_text="被测产品")
    dut = models.ForeignKey(to='oms.Device', related_name="tms_jl_dut", on_delete=models.DO_NOTHING, verbose_name="被测设备", db_constraint=False, help_text="被测设备")
    env = models.ForeignKey(to='oms.Device', related_name="tms_jl_env", on_delete=models.DO_NOTHING, verbose_name="执行环境", db_constraint=False, help_text="执行环境")
    owner = models.ForeignKey(to='system.Users', related_name="tms_jl_owner", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")    
    tcs = models.ManyToManyField(to='TestCase', related_name="tms_jl_tcs", verbose_name='关联用例', db_constraint=False, help_text="关联用例")
    name = models.CharField(max_length=128, null=True, blank=True, verbose_name="任务名称", help_text="任务名称")  
    type = models.CharField(max_length=50, default="0", verbose_name="任务类型", help_text="任务类型")
    group = models.CharField(max_length=50, default="0", verbose_name="任务分组", help_text="任务分组")
    tag = models.CharField(max_length=50, default="0", verbose_name="标签", help_text="标签")
    policy = models.CharField(max_length=256, null=True, blank=True, verbose_name="执行策略", help_text="执行策略")
    percentage = models.IntegerField(default=0, verbose_name="任务进度", help_text="任务进度")
    invokeScript = models.CharField(max_length=256, null=True, blank=True, verbose_name="执行脚本", help_text="执行脚本")
    cronExpression = models.CharField(max_length=256, null=True, blank=True, verbose_name="cron表达式", help_text="cron表达式")
    startTime = models.DateTimeField(null=True, blank=True, help_text="启动时间", verbose_name="启动时间")
    endTime = models.DateTimeField(null=True, blank=True, help_text="完成时间", verbose_name="完成时间")
    detail = models.TextField(null=True, blank=True, verbose_name="详细日志", help_text="详细日志")

    class Meta:
        db_table = table_prefix + "tms_joblog"
        verbose_name = '执行日志表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)


"""测试日志管理"""
class TestLog(CoreModel):
    testcase = models.ForeignKey(to='TestCase', related_name="tms_tl_tc", on_delete=models.CASCADE, db_constraint=False, verbose_name="关联用例", help_text="关联用例")
    joblog = models.ForeignKey(to='JobLog', related_name="tms_tl_jl", on_delete=models.CASCADE, db_constraint=False, null=True, blank=True, verbose_name="任务日志", help_text="任务日志")
    product = models.ForeignKey(to='pms.Product', related_name="tms_tl_pro", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="所属产品", help_text="所属产品")
    module = models.ForeignKey(to='pms.Module', related_name="tms_tl_mod", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="所属模块", help_text="所属模块")
    field = models.ForeignKey(to='stms.ProtocolField', related_name="tms_tl_field", on_delete=models.DO_NOTHING, db_constraint=False, null=True, blank=True, verbose_name="所属字段", help_text="所属字段")
    bugs = models.ManyToManyField(to='Bug', related_name="tms_tl_bugs", blank=True, verbose_name='关联缺陷', db_constraint=False, help_text="关联缺陷")
    reqs = models.ManyToManyField(to='pms.Requirement', related_name="tms_tl_reqs", blank=True, verbose_name='关联需求', db_constraint=False, help_text="关联需求")
    tcs = models.ManyToManyField(to='TestCase', related_name="tms_tl_tcs", blank=True, verbose_name='关联用例', db_constraint=False, help_text="关联用例")
    number = models.CharField(max_length=256, verbose_name="用例编号", help_text="用例编号")
    name = models.CharField(max_length=256, null=True, blank=True, verbose_name="用例名称", help_text="用例名称")
    level = models.CharField(max_length=50, default='0', verbose_name="用例级别", help_text="用例级别")
    type = models.CharField(max_length=50, default='0', verbose_name="用例类型", help_text="用例类型")
    stage = models.CharField(max_length=50, default='0', verbose_name="适用阶段", help_text="适用阶段")
    isauto = models.CharField(max_length=50, default='Y', verbose_name="是否可自动化", help_text="是否可自动化")
    precondition = models.TextField(null=True, blank=True, verbose_name="预置条件", help_text="预置条件")
    steps = models.JSONField(default=dict, verbose_name="操作步骤", help_text="操作步骤")
    actual = models.TextField(null=True, blank=True, verbose_name="实际值", help_text="实际值")
    detail = models.TextField(null=True, blank=True, verbose_name="详细日志", help_text="详细日志")
    startTime = models.DateTimeField(null=True, blank=True, help_text="开始时间", verbose_name="开始时间")
    endTime = models.DateTimeField(null=True, blank=True, help_text="结束时间", verbose_name="结束时间")

    class Meta:
        db_table = table_prefix + "tms_testlog"
        verbose_name = '用例执行结果表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)