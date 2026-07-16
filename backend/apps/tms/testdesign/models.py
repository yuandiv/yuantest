# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
from django.utils.translation import gettext_lazy as _
import reversion


@reversion.register()
class TestDesign(CoreModel):
    name = models.CharField(max_length=256, verbose_name="设计名称")
    product = models.ForeignKey(
        to="pms.Product",
        related_name="testdesign_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品",
    )
    reqs = models.JSONField(default=list, verbose_name="关联需求ID列表", blank=True)
    design_source = models.CharField(max_length=20, default="manual", verbose_name="设计来源")
    design_config = models.JSONField(default=dict, verbose_name="AI生成配置", blank=True)
    evaluation_report = models.JSONField(default=dict, verbose_name="评估报告", blank=True)
    review_status = models.CharField(
        max_length=20, default="draft",
        verbose_name="评审状态",
        help_text="draft=草稿, reviewing=评审中, approved=已通过, rejected=已驳回"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "tms_testdesign"
        verbose_name = "测试设计"
        verbose_name_plural = verbose_name
        ordering = ("-create_time",)
