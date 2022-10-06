# -*- coding: utf-8 -*-

from pickle import TRUE
from django.db import models
from api.utils.models import CoreModel, table_prefix

"""产品缺陷管理"""
class Bug(CoreModel):
    version_occur = models.ForeignKey(to='pms.Version', related_name="tms_occur", on_delete=models.CASCADE, db_constraint=False,  verbose_name="影响版本", help_text="影响版本")
    version_resolve = models.ForeignKey(to='pms.Version', related_name="tms_resolve",  on_delete=models.CASCADE, db_constraint=False,  verbose_name="计划修复的版本", help_text="计划修复的版本")
    version_actual = models.ForeignKey(to='pms.Version', related_name="tms_actual", on_delete=models.CASCADE, db_constraint=False,  verbose_name="实际修复的版本", help_text="实际修复的版本")
    module = models.ForeignKey(to='pms.Module', related_name="tms_bug", on_delete=models.CASCADE, db_constraint=False, verbose_name="父模块", help_text="父模块")
    requirement = models.ForeignKey(to='pms.Requirement', related_name="tms_bug", on_delete=models.CASCADE, db_constraint=False, verbose_name="父需求", help_text="父需求")
    owner = models.ForeignKey(to='system.Users', related_name="tms_bug", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")
    testcases = models.ManyToManyField(to='TestCase', related_name="tms_bug", verbose_name='关联用例', db_constraint=False, help_text="关联用例")
    name = models.CharField(unique=True, max_length=128, verbose_name="缺陷名称", help_text="缺陷名称")
    type = models.CharField(max_length=128, verbose_name="缺陷类型", help_text="缺陷类型")
    priority = models.CharField(max_length=50, default="0", verbose_name="优先级", help_text="优先级")
    gravity = models.CharField(max_length=50, default="0", verbose_name="严重性", help_text="严重性")
    tag = models.CharField(max_length=50, default="0", verbose_name="标签", help_text="标签")
    closedTime = models.DateTimeField(help_text="完成时间", verbose_name="完成时间")
    online = models.BooleanField(default=False, verbose_name="是否线上缺陷", help_text="是否线上缺陷")
    desc = models.TextField(verbose_name="缺陷描述", help_text="缺陷描述")

    class Meta:
        db_table = table_prefix + "tms_bug"
        verbose_name = '产品缺陷信息表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)

"""测试用例库管理"""
class Library(CoreModel):
    owner = models.ForeignKey(to='system.Users', related_name="tms_library", null=True, blank=True, on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")            
    name = models.CharField(max_length=128,verbose_name="用例库名称", help_text="用例库名称")
    tag = models.CharField(max_length=128, null=TRUE, blank=True, verbose_name="用例库标签", help_text="用例库标签")
    desc = models.CharField(max_length=256, null=True,blank=True, verbose_name="用例库描述", help_text="用例库描述")

    class Meta:
        db_table = table_prefix + "tms_library"
        verbose_name = '测试用例库信息表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)

"""测试用例管理"""
class TestCase(CoreModel):
    module = models.ForeignKey(to='pms.Module', related_name="tms_testcase", on_delete=models.CASCADE, db_constraint=False, null=True, blank=True, verbose_name="关联模块", help_text="关联模块")
    version = models.ForeignKey(to='pms.Version', related_name="tms_testcase", on_delete=models.CASCADE, db_constraint=False, null=True, blank=True, verbose_name="关联版本", help_text="关联版本")
    bugs = models.ManyToManyField(to='Bug', related_name="tms_testcase", verbose_name='关联缺陷', db_constraint=False, help_text="关联缺陷")
    testcases = models.ManyToManyField(to='TestCase', related_name="tms_testcase", verbose_name='关联用例', db_constraint=False, help_text="关联用例")
    number = models.CharField(unique=True, max_length=256, verbose_name="用例编号", help_text="用例编号")
    name = models.CharField(max_length=256, null=True,blank=True, verbose_name="用例名称", help_text="用例名称")
    precondition = models.TextField(null=True, blank=True, verbose_name="预置条件", help_text="预置条件")
    net = models.TextField(verbose_name="组网环境", help_text="组网环境")
    level = models.CharField(max_length=50, default='0', verbose_name="用例级别", help_text="用例级别")
    steps = models.TextField(verbose_name="操作步骤", help_text="操作步骤")
    expect = models.TextField(verbose_name="期望结果", help_text="期望结果")
    automation = models.BooleanField(default=False, verbose_name="是否可自动化", help_text="是否可自动化")
    autoparams = models.CharField(max_length=256, null=True, blank=True, verbose_name ="自动化参数", help_text="自动化参数")
    desc = models.TextField(verbose_name="用例描述", help_text="用例描述")

    class Meta:
        db_table = table_prefix + "tms_testcase"
        verbose_name = '测试用例信息表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)

# """测试日志管理"""
# class TestLog(CoreModel):
#     joblog = models.ForeignKey(to='JobLog', related_name="tms_testlog", on_delete=models.CASCADE, db_constraint=False, null=True, blank=True, verbose_name="任务日志", help_text="任务日志")
#     testcase = models.ForeignKey(to='TestCase', related_name="tms_testlog", on_delete=models.CASCADE, db_constraint=False, verbose_name="关联用例", help_text="关联用例")
#     actual = models.TextField(null=True, blank=True, verbose_name="实际值", help_text="实际值")
#     detail = models.TextField(verbose_name="详细日志", help_text="详细日志")
#     startTime = models.DateTimeField(null=True, blank=True, help_text="开始时间", verbose_name="开始时间")
#     endTime = models.DateTimeField(null=True, blank=True, help_text="结束时间", verbose_name="结束时间")

#     class Meta:
#         db_table = table_prefix + "tms_testlog"
#         verbose_name = '用例执行结果表'
#         verbose_name_plural = verbose_name
#         ordering = ('-create_time',)

# """测试场景管理"""
# class Scene(CoreModel):
#     testcases = models.ManyToManyField(to='TestCase',related_name="tms_scene", verbose_name='关联用例', db_constraint=False, help_text="关联用例")
#     name = models.CharField(max_length=256, null=True,blank=True, verbose_name="场景名称", help_text="场景名称")
#     type = models.CharField(max_length=256, verbose_name ="场景类型", help_text="场景类型")
#     desc = models.TextField(verbose_name="场景描述", help_text="场景描述")

#     class Meta:
#         db_table = table_prefix + "tms_scene"
#         verbose_name = '测试用例信息表'
#         verbose_name_plural = verbose_name
#         ordering = ('-create_time',)   

"""测试计划管理"""
class Plan(CoreModel):
    owner = models.ForeignKey(to='system.Users', related_name="tms_plan", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")
    name = models.CharField(unique=True, max_length=128, verbose_name="任务名称", help_text="任务名称")
    desc = models.CharField(max_length=256, null=True, blank=True, verbose_name="计划描述", help_text="计划描述")
    testcases = models.ManyToManyField(to='TestCase', related_name="tms_plan", blank=True, db_constraint=False, verbose_name='关联用例', help_text="关联用例")
    percentage = models.IntegerField(default=0, verbose_name="完成进度", help_text="完成进度")

    class Meta:
        db_table = table_prefix + "tms_plan"
        verbose_name = '测试计划管理表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)
