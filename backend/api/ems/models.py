# -*- coding: utf-8 -*-

from pickle import TRUE
from django.db import models
from api.utils.models import CoreModel, table_prefix

"""测试日志管理"""
class TestLog(CoreModel):
    joblog = models.ForeignKey(to='JobLog', related_name="ems_testlog", on_delete=models.CASCADE, db_constraint=False, null=True, blank=True, verbose_name="任务日志", help_text="任务日志")
    testcase = models.ForeignKey(to='TestCase', related_name="ems_testlog", on_delete=models.CASCADE, db_constraint=False, verbose_name="关联用例", help_text="关联用例")
    actual = models.TextField(null=True, blank=True, verbose_name="实际值", help_text="实际值")
    detail = models.TextField(verbose_name="详细日志", help_text="详细日志")
    startTime = models.DateTimeField(null=True, blank=True, help_text="开始时间", verbose_name="开始时间")
    endTime = models.DateTimeField(null=True, blank=True, help_text="结束时间", verbose_name="结束时间")

    class Meta:
        db_table = table_prefix + "ems_testlog"
        verbose_name = '用例执行结果表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)

"""测试任务管理"""
class Job(CoreModel):
    parent = models.ForeignKey(to='Job', related_name="ems_job", on_delete=models.CASCADE, verbose_name="父任务", null=True, blank=True, db_constraint=False, help_text="父任务")
    version = models.ForeignKey(to='Version', related_name="ems_job", on_delete=models.CASCADE, db_constraint=False,  verbose_name="实际修复的版本", help_text="实际修复的版本")
    module = models.ForeignKey(to='Module', related_name="ems_job", on_delete=models.CASCADE, db_constraint=False, verbose_name="父模块", help_text="父模块")
    testcases = models.ManyToManyField(to='TestCase', related_name="ems_job", verbose_name='关联用例', db_constraint=False, help_text="关联用例")
    name = models.CharField(unique=True, max_length=128, verbose_name="任务名称", help_text="任务名称")
    group = models.CharField(max_length=128, verbose_name="任务分组", help_text="任务分组")
    env = models.CharField(max_length=256, verbose_name="执行环境", help_text="执行环境")
    owner = models.ForeignKey(to='system.Users', related_name="ems_job", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")
    type = models.CharField(max_length=256, default="0", verbose_name="任务类型", help_text="任务类型")
    policy = models.CharField(max_length=256, null=True, blank=True, verbose_name="执行策略", help_text="执行策略")
    percentage = models.IntegerField(default=0, verbose_name="任务进度", help_text="任务进度")
    target = models.CharField(max_length=256, null=True, blank=True, verbose_name="目标信息", help_text="目标信息")
    priority = models.CharField(max_length=50, default="0", verbose_name="优先级", help_text="优先级")
    tag = models.CharField(max_length=50, default="0", verbose_name="标签", help_text="标签")
    desc = models.TextField(verbose_name="任务描述", help_text="任务描述")
    closedTime = models.DateTimeField(null=True, blank=True, help_text="完成时间", verbose_name="完成时间")

    class Meta:
        db_table = table_prefix + "ems_job"
        verbose_name = '任务管理表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)

"""执行日志管理"""
class JobLog(CoreModel):
    job = models.ForeignKey(to='Job', related_name="ems_joblog", on_delete=models.CASCADE,db_constraint=False, verbose_name="定时任务", help_text="定时任务")
    endTime = models.DateTimeField(null=True, blank=True, help_text="结束时间", verbose_name="结束时间")
    detail = models.TextField(default="", verbose_name="详细日志", help_text="详细日志")

    class Meta:
        db_table = table_prefix + "ems_joblog"
        verbose_name = '执行日志表'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)