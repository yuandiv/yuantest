# -*- coding: utf-8 -*-

from time import time
from django.db import models
from core.models import CoreModel, table_prefix
from django.utils.translation import gettext_lazy as _
import reversion


def timestamp_bug():
    return "BUG" + str(round(time() * 100000))


@reversion.register()
class Bug(CoreModel):
    product = models.ForeignKey(
        to="pms.Product",
        related_name="bug_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品",
    )
    module = models.ForeignKey(
        to="pms.Module",
        related_name="bug_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父模块",
    )
    version = models.ForeignKey(
        to="pms.Version",
        related_name="bug_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="影响版本",
    )
    tcs = models.ManyToManyField(
        to="tms.TestCase",
        related_name="bug_set",
        db_constraint=False,
        verbose_name="关联用例",
    )
    owner = models.ForeignKey(
        to="sys.Users",
        related_name="bug_towner_set",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
    )
    number = models.CharField(
        unique=True, max_length=128, default=timestamp_bug, verbose_name="缺陷编号"
    )
    name = models.CharField(max_length=128, verbose_name="缺陷名称")
    type = models.CharField(max_length=50, default="0", verbose_name="缺陷类型")
    priority = models.CharField(max_length=50, default="0", verbose_name="优先级")
    gravity = models.CharField(max_length=50, default="0", verbose_name="严重性")
    description = models.TextField(verbose_name="缺陷描述")

    resolved_time_expected = models.DateTimeField(
        null=True, blank=True, verbose_name="期望解决时间"
    )
    resolved_type = models.CharField(max_length=50, blank=True, verbose_name="解决类型")
    resolved_time = models.DateTimeField(
        null=True, blank=True, verbose_name="实际解决时间"
    )
    resolved_version = models.ForeignKey(
        null=True,
        blank=True,
        to="pms.Version",
        related_name="bug_resolved_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="解决版本",
    )
    resolved_description = models.TextField(blank=True, verbose_name="解决描述")
    activated_description = models.TextField(blank=True, verbose_name="激活描述")
    pending_description = models.TextField(blank=True, verbose_name="挂起描述")
    closed_time = models.DateTimeField(null=True, blank=True, verbose_name="关闭时间")
    closed_description = models.TextField(blank=True, verbose_name="挂起描述")

    class Meta:
        db_table = table_prefix + "tms_bug"
        verbose_name = "缺陷管理"
        verbose_name_plural = verbose_name
        ordering = ("-update_time",)

    def __str__(self) -> str:
        return self.number
