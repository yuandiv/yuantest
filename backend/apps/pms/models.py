# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
import reversion

"""产品对象"""


class Product(CoreModel):
    owner = models.ForeignKey(
        null=True,
        blank=True,
        to='sys.Users',
        related_name="pms_pro_owner",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
    )
    name = models.CharField(
        unique=True,
        max_length=128,
        verbose_name="产品名称",
        help_text="产品名称"
    )
    number = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="产品编号",
        help_text="产品编号"
    )
    type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="产品类型",
        help_text="产品类型"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "pms_product"
        verbose_name = '产品管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""产品版本对象"""


@reversion.register()
class Version(CoreModel):
    product = models.ForeignKey(
        null=True,
        blank=True,
        to='Product',
        related_name="pms_ver_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息",
        help_text="产品信息"
    )
    owner = models.ForeignKey(
        null=True,
        blank=True,
        to='sys.Users',
        related_name="pms_ver_owner",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
    )
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='Version',
        related_name="pms_ver_parent",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父版本",
        help_text="父版本"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="版本名称",
        help_text="版本名称"
    )
    source = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="源码地址",
        help_text="源码地址"
    )
    download = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="下载地址",
        help_text="下载地址"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        unique_together = (('product', 'name'))
        db_table = table_prefix + "pms_version"
        verbose_name = '版本管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""产品模块对象"""


@reversion.register()
class Module(CoreModel):
    product = models.ForeignKey(
        to='Product',
        related_name="pms_mod_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息",
        help_text="产品信息"
    )
    owner = models.ForeignKey(
        null=True,
        blank=True,
        to='sys.Users',
        related_name="pms_mod_owner",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
    )
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='Module',
        related_name="pms_mod_parent",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父模块",
        help_text="父模块"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="模块名称",
        help_text="模块名称"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        unique_together = (('product', 'name'))
        db_table = table_prefix + "pms_module"
        verbose_name = '模块管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""测试需求对象"""


@reversion.register()
class Requirement(CoreModel):
    product = models.ForeignKey(
        to='Product',
        related_name="pms_req_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息",
        help_text="产品信息"
    )
    module = models.ForeignKey(
        to='Module',
        related_name="pms_req_mod",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="模块信息",
        help_text="模块信息"
    )
    owner = models.ForeignKey(
        to='sys.Users',
        related_name="pms_req_owner",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
    )
    reviewers = models.ManyToManyField(
        to='sys.Users',
        related_name="pms_req_reviewer",
        db_constraint=False,
        verbose_name="评审人",
        help_text="评审人"
    )
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='Requirement',
        related_name="pms_req_parent",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父需求",
        help_text="父需求"
    )
    closed_by = models.ForeignKey(
        null=True,
        blank=True,
        to='sys.Users',
        related_name="pms_req_closed_by",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="关闭人",
        help_text="关闭人"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="需求名称",
        help_text="需求名称"
    )
    come_from = models.CharField(
        max_length=50,
        default="0",
        verbose_name="需求来源",
        help_text="需求来源"
    )
    type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="需求类型",
        help_text="需求类型"
    )
    priority = models.CharField(
        max_length=50,
        default="0",
        verbose_name="优先级",
        help_text="优先级"
    )
    closed_type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="需求关闭类型",
        help_text="需求关闭类型"
    )
    desc = models.TextField(
        verbose_name="需求描述",
        help_text="需求描述"
    )
    criteria = models.TextField(
        verbose_name="验收标准",
        help_text="验收标准"
    )

    class Meta:
        unique_together = (('product', 'name'))
        db_table = table_prefix + "pms_requirement"
        verbose_name = '需求管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

    def __str__(self) -> str:
        return self.name
