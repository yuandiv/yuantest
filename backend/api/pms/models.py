# -*- coding: utf-8 -*-

from django.db import models
from api.utils.models import CoreModel, table_prefix

"""产品对象"""


class Product(CoreModel):
    owner = models.ForeignKey(
        null=True,
        blank=True,
        to='system.Users',
        related_name="pms_pro_owner",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="产品名称",
        help_text="产品名称"
    )
    number = models.CharField(
        unique=True,
        max_length=128,
        verbose_name="产品编号",
        help_text="产品编号"
    )
    type = models.CharField(
        max_length=128,
        default="0",
        verbose_name="产品类型",
        help_text="产品类型"
    )
    desc = models.TextField(
        null=True,
        blank=True,
        verbose_name="产品描述",
        help_text="产品描述"
    )

    class Meta:
        db_table = table_prefix + "pms_product"
        verbose_name = '产品对象信息表'
        verbose_name_plural = verbose_name
        ordering = ('sort',)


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
        to='system.Users',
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
    desc = models.TextField(
        null=True,
        blank=True,
        verbose_name="版本描述",
        help_text="版本描述"
    )

    class Meta:
        db_table = table_prefix + "pms_version"
        verbose_name = '产品版本信息表'
        verbose_name_plural = verbose_name
        ordering = ('sort',)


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
        to='system.Users',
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
    desc = models.TextField(
        null=True,
        blank=True,
        verbose_name="模块描述",
        help_text="模块描述"
    )

    class Meta:
        db_table = table_prefix + "pms_module"
        verbose_name = '产品模块信息表'
        verbose_name_plural = verbose_name
        ordering = ('sort',)


"""产品需求对象"""


class Requirement(CoreModel):
    product = models.ForeignKey(
        to='Product',
        related_name="pms_req_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息",
        help_text="产品信息"
    )
    version = models.ForeignKey(
        to='Version',
        related_name="pms_req_ver",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="版本信息",
        help_text="版本信息"
    )
    module = models.ForeignKey(
        to='Module',
        related_name="pms_req_mod",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="模块信息",
        help_text="模块信息"
    )
    reqs = models.ManyToManyField(
        blank=True,
        to='Requirement',
        related_name="pms_req_reqs",
        db_constraint=False,
        verbose_name='关联需求',
        help_text="关联需求"
    )
    tcs = models.ManyToManyField(
        blank=True,
        to='tms.TestCase',
        related_name="pms_req_tcs",
        db_constraint=False,
        verbose_name="关联用例",
        help_text="关联用例"
    )
    bugs = models.ManyToManyField(
        blank=True,
        to='tms.Bug',
        related_name="pms_req_bugs",
        db_constraint=False,
        verbose_name="关联缺陷",
        help_text="关联缺陷"
    )
    owner = models.ForeignKey(
        to='system.Users',
        related_name="pms_req_reviewer",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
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
    closedBy = models.ForeignKey(
        null=True,
        blank=True,
        to='system.Users',
        related_name="pms_req_closedBy",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="关闭人",
        help_text="关闭人"
    )
    name = models.CharField(
        unique=True,
        max_length=128,
        verbose_name="需求名称",
        help_text="需求名称"
    )
    cfrom = models.CharField(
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
    close = models.CharField(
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
        db_table = table_prefix + "pms_requirement"
        verbose_name = '产品需求信息表'
        verbose_name_plural = verbose_name
        ordering = ('sort',)
