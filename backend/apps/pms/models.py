# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, HistoricalRecords, table_prefix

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
    history = HistoricalRecords()

    def __str__(self) -> str:
        return self.name

    class Meta:
        unique_together = (('product', 'name'))
        db_table = table_prefix + "pms_version"
        verbose_name = '版本管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""产品模块对象"""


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
    history = HistoricalRecords()

    def __str__(self) -> str:
        return self.name

    class Meta:
        unique_together = (('product', 'name'))
        db_table = table_prefix + "pms_module"
        verbose_name = '模块管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)
