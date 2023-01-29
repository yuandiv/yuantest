# -*- coding: utf-8 -*-

from django.db import models
from api.utils.models import CoreModel, table_prefix

"""协议类型对象"""


class ProtocolType(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_ptype_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息",
        help_text="产品信息"
    )
    module = models.ForeignKey(
        to='pms.Module',
        related_name="sms_ptype_mod",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="模块信息",
        help_text="模块信息"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="模块名称",
        help_text="模块名称"
    )
    desc = models.TextField(
        null=True,
        blank=True,
        verbose_name="协议描述",
        help_text="协议描述"
    )

    class Meta:
        db_table = table_prefix + "sms_protocol_type"
        verbose_name = '产品模块信息表'
        verbose_name_plural = verbose_name
        ordering = ('sort',)


"""协议字段对象"""


class ProtocolField(CoreModel):
    protocol = models.ForeignKey(
        to='ProtocolType',
        related_name="sms_pfield_proto",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议类型",
        help_text="协议类型"
    )
    name = models.CharField(
        max_length=256,
        verbose_name="字段名称",
        help_text="字段名称"
    )
    sdx = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="字段别名",
        help_text="字段别名"
    )
    type = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="字段类型",
        help_text="字段类型"
    )
    length = models.IntegerField(
        null=True,
        blank=True,
        verbose_name="字段长度",
        help_text="字段长度"
    )
    desc = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="字段描述",
        help_text="字段描述"
    )
    tshark = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="过滤条件",
        help_text="过滤条件"
    )
    demo = models.TextField(
        null=True,
        blank=True,
        verbose_name="字段示例",
        help_text="字段示例"
    )
    isjx = models.CharField(
        max_length=256,
        default="Y",
        verbose_name="是否解析",
        help_text="是否解析"
    )
    istl = models.CharField(
        max_length=256,
        default="N",
        verbose_name="是否通联",
        help_text="是否通联"
    )
    issx = models.CharField(
        max_length=256,
        default="N",
        verbose_name="是否筛选",
        help_text="是否筛选"
    )

    class Meta:
        db_table = table_prefix + "sms_protocol_field"
        verbose_name = '字段信息表'
        verbose_name_plural = verbose_name
        ordering = ('sort',)


class ProtocolCase(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_pcase_product",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息",
        help_text="产品信息"
    )
    module = models.ForeignKey(
        to='pms.Module',
        related_name="sms_pcase_mod",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="模块信息",
        help_text="模块信息"
    )
    protocol = models.ForeignKey(
        null=True,
        blank=True,
        to='ProtocolType',
        related_name="sms_pcase_type",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议类型",
        help_text="协议类型"
    )
    field = models.ForeignKey(
        null=True,
        blank=True,
        to='ProtocolField',
        related_name="sms_pcase_field",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议字段",
        help_text="协议字段"
    )
    name = models.CharField(
        max_length=256,
        verbose_name="用例名称",
        help_text="用例名称"
    )
    type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="用例类型",
        help_text="用例类型"
    )
    pcap = models.CharField(
        null=True,
        unique=True,
        max_length=256,
        verbose_name="Pcap路径",
        help_text="Pcap路径"
    )
    rule = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="Rule路径",
        help_text="Rule路径"
    )
    exp = models.TextField(
        null=True,
        blank=True,
        verbose_name="期望值",
        help_text="期望值"
    )

    class Meta:
        db_table = table_prefix + "sms_protocol_case"
        verbose_name = '协议用例表'
        verbose_name_plural = verbose_name
        ordering = ('sort',)
