# -*- coding: utf-8 -*-

from time import time
from django.db import models
from core.models import CoreModel, table_prefix
from django.utils.translation import gettext_lazy as _
import reversion


def timestamp_bug():
    return 'BUG' + str(round(time()*100000))


@reversion.register()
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
        related_name="tms_bug_module",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父模块",
        help_text="父模块"
    )
    version = models.ForeignKey(
        to='pms.Version',
        related_name="tms_bug_version",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="影响版本",
        help_text="影响版本"
    )
    tcs = models.ManyToManyField(
        to='tms.TestCase',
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

    class Meta:
        db_table = table_prefix + "tms_bug"
        verbose_name = '缺陷管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

    def __str__(self) -> str:
        return self.number
