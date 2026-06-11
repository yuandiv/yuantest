# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, BaseModel, table_prefix


class RequirementAnalysis(CoreModel):
    """需求分析记录"""

    product = models.ForeignKey(
        to="pms.Product",
        related_name="requirement_analysis_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品",
    )
    requirements = models.ManyToManyField(
        to="pms.Requirement",
        related_name="analysis_set",
        db_constraint=False,
        verbose_name="分析的需求",
    )
    analysis_types = models.JSONField(
        default=list,
        verbose_name="分析类型",
    )
    items = models.JSONField(
        default=list,
        verbose_name="分析条目",
        help_text="每条需求的评分和问题列表",
    )
    report = models.TextField(
        default="",
        verbose_name="分析报告",
        help_text="综合分析报告（Markdown 格式）",
    )
    quality_score = models.IntegerField(
        null=True,
        blank=True,
        verbose_name="质量评分(0-100)",
    )
    summary = models.TextField(
        default="",
        verbose_name="分析摘要",
    )
    status = models.CharField(
        default="completed",
        max_length=32,
        verbose_name="状态",
    )

    class Meta:
        db_table = table_prefix + "pms_requirement_analysis"
        app_label = "pms"
        verbose_name = "需求分析记录"
        verbose_name_plural = verbose_name
        ordering = ("-create_time",)

    def __str__(self):
        return f"需求分析 - {self.product} - {self.create_time}"


class AnalysisFeedback(BaseModel):
    """分析反馈记录"""

    FEEDBACK_TYPE_CHOICES = (
        ("false_positive", "误报"),
        ("false_negative", "漏报"),
        ("useful", "有用"),
        ("not_useful", "无用"),
    )

    analysis = models.ForeignKey(
        to="RequirementAnalysis",
        related_name="feedback_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="分析记录",
    )
    requirement = models.ForeignKey(
        to="pms.Requirement",
        related_name="analysis_feedback_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="需求",
    )
    feedback_type = models.CharField(
        max_length=50,
        choices=FEEDBACK_TYPE_CHOICES,
        verbose_name="反馈类型",
    )
    issue_index = models.IntegerField(
        default=0,
        verbose_name="问题索引",
    )
    comment = models.TextField(
        default="",
        verbose_name="用户评论",
    )

    class Meta:
        db_table = table_prefix + "pms_analysis_feedback"
        app_label = "pms"
        verbose_name = "分析反馈"
        verbose_name_plural = verbose_name
        ordering = ("-create_time",)

    def __str__(self):
        return f"{self.get_feedback_type_display()} - {self.requirement}"
