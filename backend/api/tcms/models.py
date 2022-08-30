# -*- coding: utf-8 -*-

from django.db import models
from api.utils.models import CoreModel, table_prefix

class Product(CoreModel):
    parent = models.ForeignKey(to='Product', on_delete=models.CASCADE, null=True, blank=True, db_constraint=False, verbose_name="父产品", help_text="父产品")
    name = models.CharField(unique=True, max_length=128,verbose_name="产品名称", help_text="产品名称")
    type = models.CharField(max_length=128, default="0", verbose_name="产品类型", help_text="产品类型")

class Version(CoreModel):
    product = models.ForeignKey(to='Product', on_delete=models.CASCADE, db_constraint=False, verbose_name="产品信息", help_text="产品信息")
    parent = models.ForeignKey(to='Version', on_delete=models.CASCADE, db_constraint=False, verbose_name="父版本", help_text="父版本")
    name = models.CharField(unique=True, max_length=128, verbose_name="版本名称", help_text="版本名称")

class Iterate(CoreModel):
    version = models.ManyToManyField(to='Version', verbose_name='关联版本', db_constraint=False, help_text="关联版本")
    name = models.CharField(unique=True, max_length=128, verbose_name="迭代名称", help_text="迭代名称")
    finishTime = models.DateTimeField(help_text="完成时间", verbose_name="完成时间")


class Feature(CoreModel):
    version = models.ForeignKey(to='Version', on_delete=models.CASCADE,db_constraint=False,  verbose_name="产品版本信息", help_text="产品版本信息")
    parent = models.ForeignKey(to='Feature', on_delete=models.CASCADE, db_constraint=False, verbose_name="父特性", help_text="父特性")
    name = models.CharField(unique=True, max_length=128, verbose_name="特性名称", help_text="特性名称")

class Requirement(CoreModel):
    version = models.ForeignKey(to='Version', on_delete=models.CASCADE,db_constraint=False,  verbose_name="产品版本信息", help_text="产品版本信息")
    parent = models.ForeignKey(to='Requirement', on_delete=models.CASCADE, db_constraint=False, verbose_name="父需求", help_text="父需求")
    name = models.CharField(unique=True, max_length=128, verbose_name="需求名称", help_text="需求名称")
    content = models.TextField(verbose_name="需求内容", help_text="需求内容")
    priority = models.CharField(max_length=128, default="0", verbose_name="优先级", help_text="优先级")





class Job(CoreModel):
    parent = models.ForeignKey(to='Job', on_delete=models.CASCADE, verbose_name="父任务",
                               null=True, blank=True, db_constraint=False, help_text="父任务")
    name = models.CharField(unique=True, max_length=128,
                            verbose_name="任务名称", help_text="任务名称")
    group = models.CharField(
        max_length=128, verbose_name="任务分组", help_text="任务分组")
    cases = models.TextField(verbose_name="执行用例", help_text="执行用例")
    env = models.CharField(
        max_length=256, verbose_name="执行环境", help_text="执行环境")
    product = models.CharField(
        max_length=256, null=True, blank=True, verbose_name="产品参数", help_text="产品参数")
    params = models.CharField(
        max_length=256, null=True, blank=True, verbose_name="比对参数", help_text="比对参数")
    type = models.CharField(
        max_length=256, default="0", verbose_name="任务类型", help_text="任务类型")
    isdt = models.CharField(max_length=256, default="N",
                            verbose_name="是否动态比对", help_text="是否动态比对")
    desc = models.CharField(max_length=256, null=True,
                            blank=True, verbose_name="任务描述", help_text="任务描述")
    policy = models.CharField(
        max_length=256, null=True, blank=True, verbose_name="执行策略", help_text="执行策略")
    percentage = models.IntegerField(
        default=0, verbose_name="执行进度", help_text="执行进度")
    target = models.CharField(
        max_length=256, null=True, blank=True, verbose_name="目标路径", help_text="目标路径")
    validTime = models.DateTimeField(
        auto_now_add=True, null=True, blank=True, help_text="生效时间", verbose_name="生效时间")

    class Meta:
        db_table = table_prefix + "ptms_job"
        verbose_name = '定时任务表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)


class JobLog(CoreModel):
    job = models.ForeignKey(to='Job', on_delete=models.CASCADE,
                            db_constraint=False, verbose_name="定时任务", help_text="定时任务")
    endTime = models.DateTimeField(
        null=True, blank=True, help_text="结束时间", verbose_name="结束时间")
    detail = models.TextField(
        default="", verbose_name="详细日志", help_text="详细日志")

    class Meta:
        db_table = table_prefix + "ptms_joblog"
        verbose_name = '执行日志表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)


class ProtocolType(CoreModel):
    name = models.CharField(unique=True, max_length=256,
                            verbose_name="协议名称", help_text="协议名称")
    type = models.CharField(max_length=256, null=True,
                            blank=True, verbose_name="协议类别", help_text="协议类别")
    desc = models.CharField(max_length=256, null=True,
                            blank=True, verbose_name="协议描述", help_text="协议描述")

    class Meta:
        db_table = table_prefix + "ptms_protocol_type"
        verbose_name = '协议信息表'
        verbose_name_plural = verbose_name
        ordering = ('id',)


class ProtocolField(CoreModel):
    protocol = models.ForeignKey(to='ProtocolType', on_delete=models.PROTECT,
                                 db_constraint=False, verbose_name="网络协议", help_text="网络协议")
    name = models.CharField(
        max_length=256, verbose_name="字段名称", help_text="字段名称")
    sdx = models.CharField(max_length=256, null=True,
                           blank=True, verbose_name="字段别名", help_text="字段别名")
    type = models.CharField(max_length=256, null=True,
                            blank=True, verbose_name="字段类型", help_text="字段类型")
    length = models.IntegerField(
        null=True, blank=True, verbose_name="字段长度", help_text="字段长度")
    desc = models.CharField(max_length=256, null=True,
                            blank=True, verbose_name="字段描述", help_text="字段描述")
    tshark = models.CharField(
        max_length=256, null=True, blank=True, verbose_name="过滤条件", help_text="过滤条件")
    demo = models.TextField(null=True, blank=True,
                            verbose_name="字段示例", help_text="字段示例")
    isjx = models.CharField(max_length=256, default="Y",
                            verbose_name="是否解析", help_text="是否解析")
    istl = models.CharField(max_length=256, default="N",
                            verbose_name="是否通联", help_text="是否通联")
    issx = models.CharField(max_length=256, default="N",
                            verbose_name="是否筛选", help_text="是否筛选")

    class Meta:
        db_table = table_prefix + "ptms_protocol_field"
        verbose_name = '字段信息表'
        verbose_name_plural = verbose_name
        ordering = ('id',)


class TestCase(CoreModel):
    field = models.ForeignKey(to='ProtocolField', on_delete=models.PROTECT,
                              db_constraint=False, verbose_name="协议字段", help_text="协议字段")
    number = models.CharField(
        unique=True, max_length=256, verbose_name="用例编号", help_text="用例编号")
    pcap = models.CharField(null=True, blank=True, max_length=256,
                            verbose_name="Pcap路径", help_text="Pcap路径")
    rule = models.CharField(null=True, blank=True, max_length=256,
                            verbose_name="Rule路径", help_text="Rule路径")
    expect = models.TextField(null=True, blank=True,
                              verbose_name="期望值", help_text="期望值")

    class Meta:
        db_table = table_prefix + "ptms_testcase"
        verbose_name = '用例信息表'
        verbose_name_plural = verbose_name
        ordering = ('id',)


class TestLog(CoreModel):
    joblog = models.ForeignKey(to='JobLog', on_delete=models.CASCADE,
                               db_constraint=False, verbose_name="任务日志", help_text="任务日志")
    testcase = models.ForeignKey(to='TestCase', on_delete=models.CASCADE,
                                 db_constraint=False, verbose_name="测试用例", help_text="测试用例")
    actual = models.TextField(null=True, blank=True,
                              verbose_name="实际值", help_text="实际值")
    detail = models.TextField(verbose_name="详细日志", help_text="详细日志")
    startTime = models.DateTimeField(
        null=True, blank=True, help_text="开始时间", verbose_name="开始时间")
    endTime = models.DateTimeField(
        null=True, blank=True, help_text="结束时间", verbose_name="结束时间")

    class Meta:
        db_table = table_prefix + "ptms_testlog"
        verbose_name = '用例执行日志表'
        verbose_name_plural = verbose_name
        ordering = ('id',)
