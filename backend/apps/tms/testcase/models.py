# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
from django.utils.translation import gettext_lazy as _
import reversion


@reversion.register()
class TestCase(CoreModel):
    product = models.ForeignKey(
        to="pms.Product",
        related_name="testcase_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品",
    )
    module = models.ForeignKey(
        to="pms.Module",
        related_name="testcase_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属模块",
    )
    number = models.CharField(unique=True, max_length=256, verbose_name="用例编号")
    name = models.CharField(max_length=1024, verbose_name="用例名称")
    reqs = models.ManyToManyField(
        to="pms.Requirement",
        related_name="testcase_set",
        db_constraint=False,
        verbose_name="关联需求",
    )
    level = models.CharField(max_length=50, default="0", verbose_name="用例级别")
    type = models.CharField(max_length=50, default="0", verbose_name="用例类型")
    stage = models.CharField(max_length=50, default="0", verbose_name="适用阶段")
    isauto = models.CharField(max_length=50, default="Y", verbose_name="是否可自动化")
    description = models.TextField(null=True, blank=True, verbose_name="测试说明")
    precondition = models.TextField(null=True, blank=True, verbose_name="预置条件")
    steps = models.JSONField(default=list, verbose_name="操作步骤")
    script = models.TextField(null=True, blank=True, verbose_name="用例脚本")
    script_source = models.CharField(
        max_length=20, default="manual", verbose_name="脚本来源",
        help_text="ai=AI生成 / manual=手动编写"
    )
    script_config = models.JSONField(
        default=dict, null=True, blank=True, verbose_name="AI生成配置",
        help_text="AI生成脚本时的配置信息"
    )
    effectiveness_score = models.FloatField(
        default=0.0,
        verbose_name="有效性评分",
        help_text="基于历史通过率和缺陷发现率计算，0-100分"
    )
    design = models.ForeignKey(
        to="tms.TestDesign",
        on_delete=models.SET_NULL,
        null=True, blank=True,
        related_name="testcases",
        db_constraint=False,
        verbose_name="关联测试设计",
        help_text="用例来源的测试设计，建立设计->用例的直接追溯链"
    )

    def __str__(self) -> str:
        return self.number

    class Meta:
        db_table = table_prefix + "tms_testcase"
        verbose_name = "用例管理"
        verbose_name_plural = verbose_name
        ordering = ("-update_time",)


class TestFramework(CoreModel):
    """测试框架配置 — 存储业务级框架组件代码"""
    name = models.CharField(max_length=128, verbose_name="框架配置名称")
    product = models.ForeignKey(
        to="pms.Product",
        on_delete=models.CASCADE,
        related_name="frameworks",
        db_constraint=False,
        verbose_name="关联产品",
    )
    framework_type = models.CharField(max_length=20, verbose_name="框架类型")
    test_type = models.CharField(
        max_length=20,
        choices=[
            ("api", "接口测试"),
            ("ui", "UI测试"),
            ("protocol", "协议测试"),
            ("performance", "性能测试"),
        ],
        verbose_name="测试类型",
    )
    base_imports = models.TextField(verbose_name="基础导入语句", default="")
    base_url = models.CharField(max_length=256, null=True, blank=True, verbose_name="默认基础URL")
    custom_assertions = models.TextField(null=True, blank=True, verbose_name="自定义断言代码")
    env_vars = models.JSONField(default=dict, verbose_name="环境变量映射")
    fixtures_code = models.TextField(null=True, blank=True, verbose_name="业务 fixture 代码")
    helpers_code = models.TextField(null=True, blank=True, verbose_name="业务辅助函数代码")
    page_objects_code = models.TextField(null=True, blank=True, verbose_name="页面对象代码")

    def __str__(self) -> str:
        return f"{self.name} ({self.framework_type}/{self.test_type})"

    class Meta:
        db_table = table_prefix + "tms_test_framework"
        verbose_name = "测试框架配置"
        verbose_name_plural = verbose_name
        unique_together = [("product", "name")]


class ScriptQualityReport(CoreModel):
    """脚本质量报告"""
    testcase = models.ForeignKey(
        to="tms.TestCase",
        on_delete=models.CASCADE,
        related_name="quality_reports",
        db_constraint=False,
        verbose_name="关联用例",
    )
    script_source = models.CharField(max_length=20, verbose_name="脚本来源")
    overall_score = models.IntegerField(verbose_name="综合评分(0-100)")
    quality_level = models.CharField(max_length=20, verbose_name="质量等级")
    syntax_passed = models.BooleanField(verbose_name="语法检查通过")
    static_score = models.IntegerField(verbose_name="静态分析评分")
    semantic_coverage = models.FloatField(verbose_name="语义覆盖率")
    details = models.JSONField(verbose_name="各层检查详情")
    suggestions = models.JSONField(default=list, verbose_name="改进建议")

    def __str__(self) -> str:
        return f"{self.testcase} - {self.quality_level}({self.overall_score})"

    class Meta:
        db_table = table_prefix + "tms_script_quality_report"
        verbose_name = "脚本质量报告"
        verbose_name_plural = verbose_name
        ordering = ["-create_time"]


class ScriptRepository(CoreModel):
    """脚本仓库配置"""
    name = models.CharField(max_length=128, verbose_name="仓库名称")
    repo_url = models.CharField(max_length=512, verbose_name="仓库地址")
    branch = models.CharField(max_length=128, default="main", verbose_name="默认分支")
    local_path = models.CharField(max_length=512, verbose_name="本地路径")
    auth_type = models.CharField(
        max_length=20,
        choices=[("ssh", "SSH"), ("https", "HTTPS")],
        default="ssh",
        verbose_name="认证方式",
    )
    ssh_key = models.TextField(null=True, blank=True, verbose_name="SSH私钥")
    last_sync = models.DateTimeField(null=True, blank=True, verbose_name="最近同步时间")
    last_commit = models.CharField(max_length=40, null=True, blank=True, verbose_name="最近commit")
    product = models.OneToOneField(
        to="pms.Product",
        on_delete=models.CASCADE,
        related_name="script_repo",
        db_constraint=False,
        verbose_name="关联产品",
    )

    def __str__(self) -> str:
        return f"{self.name} ({self.repo_url})"

    class Meta:
        db_table = table_prefix + "tms_script_repository"
        verbose_name = "脚本仓库"
        verbose_name_plural = verbose_name
