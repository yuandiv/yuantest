# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
import reversion


"""解析专项"""


@reversion.register()
class Parsing(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="pts_prsing_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    protocol = models.ForeignKey(
        to='sms.ProtocolType',
        related_name="pts_prsing_protocol",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议名称"
    )
    field = models.ForeignKey(
        to='sms.ProtocolField',
        related_name="pts_prsing_field",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议字段"
    )
    number = models.CharField(
        max_length=128,
        unique=True,
        verbose_name="用例编号"
    )
    name = models.CharField(
        default='',
        max_length=256,
        verbose_name="用例名称"
    )
    pcap = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="样本数据"
    )
    rule = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="样本规则"
    )
    expect = models.TextField(
        null=True,
        blank=True,
        verbose_name="期望值"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "pts_parsing"
        verbose_name = '解析专项'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

@reversion.register()
class Filtering(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="pts_filtering_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    number = models.CharField(
        max_length=128,
        unique=True,
        verbose_name="用例编号"
    )
    name = models.CharField(
        default='',
        max_length=256,
        verbose_name="用例名称"
    )
    pcap = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="样本数据"
    )
    rule = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="样本规则"
    )
    expect = models.TextField(
        null=True,
        blank=True,
        verbose_name="期望值"
    )
    desc = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="规则描述",
        help_text="规则描述"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "pts_filtering"
        verbose_name = '筛选测试'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

@reversion.register()
class Linking(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="pts_linking_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    protocol = models.ForeignKey(
        to='sms.ProtocolType',
        related_name="pts_linking_protocol",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议名称"
    )
    field = models.ForeignKey(
        to='sms.ProtocolField',
        related_name="pts_linking_field",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议字段"
    )
    number = models.CharField(
        max_length=128,
        unique=True,
        verbose_name="用例编号"
    )
    name = models.CharField(
        default='',
        max_length=256,
        verbose_name="用例名称"
    )
    pcap = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="样本数据"
    )
    rule = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="样本规则"
    )
    expect = models.TextField(
        null=True,
        blank=True,
        verbose_name="期望值"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "pts_linking"
        verbose_name = '通联测试'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

@reversion.register()
class Postfix(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="pts_postfix_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    packet = models.ForeignKey(
        to='sms.PacketType',
        related_name="pts_postfix_packet",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="报文名称"
    )
    field = models.ForeignKey(
        to='sms.PacketField',
        related_name="pts_postfix_field",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="报文字段"
    )
    number = models.CharField(
        max_length=128,
        unique=True,
        verbose_name="用例编号"
    )
    name = models.CharField(
        default='',
        max_length=256,
        verbose_name="用例名称"
    )
    pcap = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="样本数据"
    )
    rule = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="样本规则"
    )
    expect = models.TextField(
        null=True,
        blank=True,
        verbose_name="期望值"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        db_table = table_prefix + "pts_postfix"
        verbose_name = '后置测试'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

