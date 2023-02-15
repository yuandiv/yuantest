# -*- coding: utf-8 -*-

from django.db import models
from utils.models import AuditModel, table_prefix


"""协议测试对象"""


class ProtocolTest(AuditModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_ptest_pro",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息",
        help_text="产品信息"
    )
    module = models.ForeignKey(
        to='pms.Module',
        related_name="sms_ptest_mod",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="模块信息",
        help_text="模块信息"
    )
    field = models.ForeignKey(
        to='ProtocolField',
        related_name="sms_ptest_field",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name='协议字段',
        help_text='协议字段'
    )
    name = models.CharField(
        max_length=128,
        verbose_name="用例名称",
        help_text="用例名称"
    )
    number = models.CharField(
        unique=True,
        max_length=128,
        verbose_name="用例编号",
        help_text="用例编号"
    )
    type = models.CharField(
        default='0',
        max_length=50,
        verbose_name="用例类型",
        help_text="用例类型"
    )
    pcap = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="Pcap路径",
        help_text="Pcap路径"
    )
    rule = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="Rule路径",
        help_text="Rule路径"
    )
    expect = models.TextField(
        null=True,
        blank=True,
        verbose_name="期望值",
        help_text="期望值"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "sms_protocol_test"
        verbose_name = '协议测试'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""协议类型对象"""


class ProtocolType(AuditModel):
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
        unique=True,
        max_length=128,
        verbose_name="协议名称",
        help_text="协议名称"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "sms_protocol_type"
        verbose_name = '协议管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""协议字段对象"""


class ProtocolField(AuditModel):
    protocol = models.ForeignKey(
        to='ProtocolType',
        related_name="sms_pfield_proto",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议类型",
        help_text="协议类型"
    )
    name = models.CharField(
        unique=True,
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

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "sms_protocol_field"
        verbose_name = '字段管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)
