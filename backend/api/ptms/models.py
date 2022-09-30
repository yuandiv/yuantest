# -*- coding: utf-8 -*-

from pickle import TRUE
from django.db import models
from api.utils.models import CoreModel, table_prefix

"""产品对象"""
class Product(CoreModel):
    owner = models.ForeignKey(to='system.Users', related_name="ptms_product", null=True, blank=True, on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")            
    name = models.CharField(max_length=128,verbose_name="产品名称", help_text="产品名称")
    number = models.CharField(unique=True, max_length=128,verbose_name="产品编号", help_text="产品编号")
    type = models.CharField(max_length=128, default="0", verbose_name="产品类型", help_text="产品类型")
    desc = models.CharField(max_length=256, null=True,blank=True, verbose_name="产品描述", help_text="产品描述")

    class Meta:
        db_table = table_prefix + "ptms_product"
        verbose_name = '产品对象信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""产品版本对象"""
class Version(CoreModel):
    product = models.ForeignKey(to='Product', related_name="ptms_version", null=True, blank=True, on_delete=models.CASCADE, db_constraint=False, verbose_name="产品信息", help_text="产品信息")
    owner = models.ForeignKey(to='system.Users', related_name="ptms_version", null=True, blank=True, on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")            
    parent = models.ForeignKey(to='Version', related_name="ptms_version", null=True, blank=True, on_delete=models.CASCADE, db_constraint=False, verbose_name="父版本", help_text="父版本")
    name = models.CharField(unique=True, max_length=128, verbose_name="版本名称", help_text="版本名称")
    type = models.CharField(max_length=128, default="B", verbose_name="版本类型", help_text="版本类型")
    desc = models.CharField(max_length=256, null=True,blank=True, verbose_name="版本描述", help_text="版本描述")

    class Meta:
        db_table = table_prefix + "ptms_version"
        verbose_name = '产品版本信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""产品迭代对象"""
class Iterate(CoreModel):
    product = models.ForeignKey(to='Product', related_name="ptms_iterate", on_delete=models.CASCADE, db_constraint=False, verbose_name="产品信息", help_text="产品信息")
    owner = models.ForeignKey(to='system.Users', related_name="ptms_iterate", null=True, blank=True, on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")        
    version = models.ManyToManyField(to='Version', related_name="ptms_iterate", blank=True, db_constraint=False, verbose_name='关联版本', help_text="关联版本")
    name = models.CharField(unique=True, max_length=128, verbose_name="迭代名称", help_text="迭代名称")
    desc = models.CharField(max_length=256, null=True, blank=True, verbose_name="迭代描述", help_text="迭代描述")
    priority = models.CharField(max_length=50, default="0", verbose_name="优先级", help_text="优先级")
    startTime  = models.DateTimeField(blank=True, null=True, help_text="启动时间", verbose_name="启动时间")
    endTime = models.DateTimeField(blank=True, null=True, help_text="完成时间", verbose_name="完成时间")

    class Meta:
        db_table = table_prefix + "ptms_iterate"
        verbose_name = '产品迭代信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""产品模块对象"""
class Module(CoreModel):
    product = models.ForeignKey(to='Product', related_name="ptms_module", on_delete=models.CASCADE, db_constraint=False, verbose_name="产品信息", help_text="产品信息")
    owner = models.ForeignKey(to='system.Users', related_name="ptms_module", null=True, blank=True, on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")    
    parent = models.ForeignKey(to='Module', related_name="ptms_module", null=True, blank=True, on_delete=models.CASCADE, db_constraint=False, verbose_name="父模块", help_text="父模块")
    name = models.CharField(unique=True, max_length=128, verbose_name="模块名称", help_text="模块名称")
    desc = models.TextField(verbose_name="模块描述", help_text="模块描述")
    priority = models.CharField(max_length=50, default="0", verbose_name="优先级", help_text="优先级")

    class Meta:
        db_table = table_prefix + "ptms_module"
        verbose_name = '产品模块信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""产品需求对象"""
class Requirement(CoreModel):
    product = models.ForeignKey(to='Product', related_name="ptms_requirement", on_delete=models.CASCADE, db_constraint=False, verbose_name="产品信息", help_text="产品信息")
    version = models.ManyToManyField(to='Version', related_name="ptms_related_requirement", blank=True, db_constraint=False,  verbose_name="关联版本", help_text="关联版本")
    requirement = models.ManyToManyField(to='Requirement', related_name="ptms_related_requirement", blank=True, db_constraint=False, verbose_name='关联需求', help_text="关联需求")
    module = models.ManyToManyField(to='Module', related_name="ptms_related_requirement", blank=True, db_constraint=False,  verbose_name="关联模块", help_text="关联模块")
    iterate = models.ManyToManyField(to='Iterate', related_name="ptms_related_requirement", blank=True, db_constraint=False,  verbose_name="关联迭代", help_text="关联迭代")
    testcase = models.ManyToManyField(to='TestCase', related_name="ptms_related_requirement", blank=True, db_constraint=False,  verbose_name="关联用例", help_text="关联用例")
    bug = models.ManyToManyField(to='Bug', related_name="ptms_related_requirement", blank=True, db_constraint=False,  verbose_name="关联缺陷", help_text="关联缺陷")
    owner = models.ForeignKey(to='system.Users', related_name="ptms_requirement", null=True, blank=True, on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")    
    parent = models.ForeignKey(to='Requirement', related_name="ptms_requirement", null=True, blank=True, on_delete=models.CASCADE, db_constraint=False, verbose_name="父需求", help_text="父需求")
    name = models.CharField(unique=True, max_length=128, verbose_name="需求名称", help_text="需求名称")
    desc = models.TextField(verbose_name="需求描述", help_text="需求描述")
    priority = models.CharField(max_length=50, default="0", verbose_name="优先级", help_text="优先级")

    class Meta:
        db_table = table_prefix + "ptms_requirement"
        verbose_name = '测试环境信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""测试设备对象"""
class Device(CoreModel):
    owner = models.ForeignKey(to='system.Users', related_name="ptms_device", null=True, blank=True, on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")
    name = models.CharField(max_length=128, verbose_name="设备名称", help_text="设备名称")
    number = models.CharField(max_length=128, null=True, blank=True, verbose_name="设备型号", help_text="设备型号")
    ip = models.CharField(max_length=32, verbose_name="设备IP", help_text="设备IP")
    username = models.CharField(max_length=128, null=True, blank=True, verbose_name="用户名", help_text="用户名")
    password = models.CharField(max_length=128, null=True, blank=True, verbose_name="密码", help_text="密码")
    os = models.CharField(max_length=200, verbose_name="操作系统", help_text="操作系统")
    loginType = models.CharField(max_length=50, default='0', verbose_name="登录类型", help_text="登录类型")

    class Meta:
        db_table = table_prefix + "ptms_device"
        verbose_name = '测试环境信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""产品缺陷管理"""
class Bug(CoreModel):
    version_occur = models.ForeignKey(to='Version', related_name="ptms_occur", on_delete=models.CASCADE, db_constraint=False,  verbose_name="影响版本", help_text="影响版本")
    version_resolve = models.ForeignKey(to='Version', related_name="ptms_resolve",  on_delete=models.CASCADE, db_constraint=False,  verbose_name="计划修复的版本", help_text="计划修复的版本")
    version_actual = models.ForeignKey(to='Version', related_name="ptms_actual", on_delete=models.CASCADE, db_constraint=False,  verbose_name="实际修复的版本", help_text="实际修复的版本")
    module = models.ForeignKey(to='Module', related_name="ptms_bug", on_delete=models.CASCADE, db_constraint=False, verbose_name="父模块", help_text="父模块")
    requirement = models.ForeignKey(to='Requirement', related_name="ptms_bug", on_delete=models.CASCADE, db_constraint=False, verbose_name="父需求", help_text="父需求")
    owner = models.ForeignKey(to='system.Users', related_name="ptms_bug", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")
    testcases = models.ManyToManyField(to='TestCase', related_name="ptms_bug", verbose_name='关联用例', db_constraint=False, help_text="关联用例")
    name = models.CharField(unique=True, max_length=128, verbose_name="缺陷名称", help_text="缺陷名称")
    type = models.CharField(max_length=128, verbose_name="缺陷类型", help_text="缺陷类型")
    priority = models.CharField(max_length=50, default="0", verbose_name="优先级", help_text="优先级")
    gravity = models.CharField(max_length=50, default="0", verbose_name="严重性", help_text="严重性")
    tag = models.CharField(max_length=50, default="0", verbose_name="标签", help_text="标签")
    closedTime = models.DateTimeField(help_text="完成时间", verbose_name="完成时间")
    online = models.BooleanField(default=False, verbose_name="是否线上缺陷", help_text="是否线上缺陷")
    desc = models.TextField(verbose_name="缺陷描述", help_text="缺陷描述")

    class Meta:
        db_table = table_prefix + "ptms_bug"
        verbose_name = '产品缺陷信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""测试用例库管理"""
class Library(CoreModel):
    owner = models.ForeignKey(to='system.Users', related_name="ptms_library", null=True, blank=True, on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")            
    name = models.CharField(max_length=128,verbose_name="用例库名称", help_text="用例库名称")
    tag = models.CharField(max_length=128, null=TRUE, blank=True, verbose_name="用例库标签", help_text="用例库标签")
    desc = models.CharField(max_length=256, null=True,blank=True, verbose_name="用例库描述", help_text="用例库描述")

    class Meta:
        db_table = table_prefix + "ptms_library"
        verbose_name = '测试用例库信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""测试用例管理"""
class TestCase(CoreModel):
    module = models.ForeignKey(to='Module', related_name="ptms_testcase", on_delete=models.CASCADE, db_constraint=False, null=True, blank=True, verbose_name="关联模块", help_text="关联模块")
    version = models.ForeignKey(to='Version', related_name="ptms_testcase", on_delete=models.CASCADE, db_constraint=False, null=True, blank=True, verbose_name="关联版本", help_text="关联版本")
    bugs = models.ManyToManyField(to='Bug', related_name="ptms_testcase", verbose_name='关联缺陷', db_constraint=False, help_text="关联缺陷")
    testcases = models.ManyToManyField(to='TestCase', related_name="ptms_testcase", verbose_name='关联用例', db_constraint=False, help_text="关联用例")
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
        db_table = table_prefix + "ptms_testcase"
        verbose_name = '测试用例信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""测试日志管理"""
class TestLog(CoreModel):
    joblog = models.ForeignKey(to='JobLog', related_name="ptms_testlog", on_delete=models.CASCADE, db_constraint=False, null=True, blank=True, verbose_name="任务日志", help_text="任务日志")
    testcase = models.ForeignKey(to='TestCase', related_name="ptms_testlog", on_delete=models.CASCADE, db_constraint=False, verbose_name="关联用例", help_text="关联用例")
    actual = models.TextField(null=True, blank=True, verbose_name="实际值", help_text="实际值")
    detail = models.TextField(verbose_name="详细日志", help_text="详细日志")
    startTime = models.DateTimeField(null=True, blank=True, help_text="开始时间", verbose_name="开始时间")
    endTime = models.DateTimeField(null=True, blank=True, help_text="结束时间", verbose_name="结束时间")

    class Meta:
        db_table = table_prefix + "ptms_testlog"
        verbose_name = '用例执行结果表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""测试场景管理"""
class Scene(CoreModel):
    testcases = models.ManyToManyField(to='TestCase',related_name="ptms_scene", verbose_name='关联用例', db_constraint=False, help_text="关联用例")
    name = models.CharField(max_length=256, null=True,blank=True, verbose_name="场景名称", help_text="场景名称")
    type = models.CharField(max_length=256, verbose_name ="场景类型", help_text="场景类型")
    desc = models.TextField(verbose_name="场景描述", help_text="场景描述")

    class Meta:
        db_table = table_prefix + "ptms_scene"
        verbose_name = '测试用例信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)   

"""测试计划管理"""
class Plan(CoreModel):
    owner = models.ForeignKey(to='system.Users', related_name="ptms_plan", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")
    name = models.CharField(unique=True, max_length=128, verbose_name="任务名称", help_text="任务名称")
    desc = models.CharField(max_length=256, null=True, blank=True, verbose_name="计划描述", help_text="计划描述")
    testcases = models.ManyToManyField(to='TestCase', related_name="ptms_plan", blank=True, db_constraint=False, verbose_name='关联用例', help_text="关联用例")
    percentage = models.IntegerField(default=0, verbose_name="完成进度", help_text="完成进度")

    class Meta:
        db_table = table_prefix + "ptms_plan"
        verbose_name = '测试计划管理表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""测试任务管理"""
class Job(CoreModel):
    parent = models.ForeignKey(to='Job', related_name="ptms_job", on_delete=models.CASCADE, verbose_name="父任务", null=True, blank=True, db_constraint=False, help_text="父任务")
    version = models.ForeignKey(to='Version', related_name="ptms_job", on_delete=models.CASCADE, db_constraint=False,  verbose_name="实际修复的版本", help_text="实际修复的版本")
    module = models.ForeignKey(to='Module', related_name="ptms_job", on_delete=models.CASCADE, db_constraint=False, verbose_name="父模块", help_text="父模块")
    testcases = models.ManyToManyField(to='TestCase', related_name="ptms_job", verbose_name='关联用例', db_constraint=False, help_text="关联用例")
    name = models.CharField(unique=True, max_length=128, verbose_name="任务名称", help_text="任务名称")
    group = models.CharField(max_length=128, verbose_name="任务分组", help_text="任务分组")
    env = models.CharField(max_length=256, verbose_name="执行环境", help_text="执行环境")
    owner = models.ForeignKey(to='system.Users', related_name="ptms_job", on_delete=models.DO_NOTHING, db_constraint=False, verbose_name="负责人", help_text="负责人")
    type = models.CharField(max_length=256, default="0", verbose_name="任务类型", help_text="任务类型")
    policy = models.CharField(max_length=256, null=True, blank=True, verbose_name="执行策略", help_text="执行策略")
    percentage = models.IntegerField(default=0, verbose_name="任务进度", help_text="任务进度")
    target = models.CharField(max_length=256, null=True, blank=True, verbose_name="目标信息", help_text="目标信息")
    priority = models.CharField(max_length=50, default="0", verbose_name="优先级", help_text="优先级")
    tag = models.CharField(max_length=50, default="0", verbose_name="标签", help_text="标签")
    desc = models.TextField(verbose_name="任务描述", help_text="任务描述")
    closedTime = models.DateTimeField(null=True, blank=True, help_text="完成时间", verbose_name="完成时间")

    class Meta:
        db_table = table_prefix + "ptms_job"
        verbose_name = '任务管理表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

"""执行日志管理"""
class JobLog(CoreModel):
    job = models.ForeignKey(to='Job', related_name="ptms_joblog", on_delete=models.CASCADE,db_constraint=False, verbose_name="定时任务", help_text="定时任务")
    endTime = models.DateTimeField(null=True, blank=True, help_text="结束时间", verbose_name="结束时间")
    detail = models.TextField(default="", verbose_name="详细日志", help_text="详细日志")

    class Meta:
        db_table = table_prefix + "ptms_joblog"
        verbose_name = '执行日志表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)