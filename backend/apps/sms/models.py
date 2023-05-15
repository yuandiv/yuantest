# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
import reversion


"""协议类型"""


class ProtocolType(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_protocol_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="协议名称",
        help_text="协议名称"
    )
    desc = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="协议描述",
        help_text="协议描述"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        unique_together = (('product', 'name'))
        db_table = table_prefix + "sms_protocol_type"
        verbose_name = '协议类型'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""协议字段"""


@reversion.register()
class ProtocolField(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_protocol_field_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    protocol = models.ForeignKey(
        to='ProtocolType',
        related_name="sms_protocol_field_protocol",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议名称"
    )
    name = models.CharField(
        max_length=128,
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
        unique_together = (('product', 'protocol', 'name'))
        db_table = table_prefix + "sms_protocol_field"
        verbose_name = '协议字段'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""报文类型"""


class PacketType(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_packet_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="业务报文"
    )
    desc = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="报文描述"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        unique_together = (('product', 'name'))
        db_table = table_prefix + "sms_packet_type"
        verbose_name = '报文类型'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""协议字段"""


@reversion.register()
class PacketField(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_packet_field_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    packet = models.ForeignKey(
        to='PacketType',
        related_name="sms_packet_field_packet",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="报文名称"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="字段名称",
        help_text="字段名称"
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

    def __str__(self) -> str:
        return self.name

    class Meta:
        unique_together = (('product', 'packet', 'name'))
        db_table = table_prefix + "sms_packet_field"
        verbose_name = '报文字段'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""接口对象"""


@reversion.register()
class Parsing(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_prsing_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    protocol = models.ForeignKey(
        to='ProtocolType',
        related_name="sms_prsing_protocol",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议名称"
    )
    field = models.ForeignKey(
        to='ProtocolField',
        related_name="sms_prsing_field",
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
        db_table = table_prefix + "sms_parsing"
        verbose_name = '解析专项'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

@reversion.register()
class Filtering(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_filtering_prodcut",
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
        db_table = table_prefix + "sms_filtering"
        verbose_name = '筛选测试'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

@reversion.register()
class Linking(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_linking_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    protocol = models.ForeignKey(
        to='ProtocolType',
        related_name="sms_linking_protocol",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议名称"
    )
    field = models.ForeignKey(
        to='ProtocolField',
        related_name="sms_linking_field",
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
        db_table = table_prefix + "sms_linking"
        verbose_name = '通联测试'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

@reversion.register()
class Postfix(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="sms_postfix_prodcut",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    protocol = models.ForeignKey(
        to='ProtocolType',
        related_name="sms_postfix_protocol",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议名称"
    )
    field = models.ForeignKey(
        to='ProtocolField',
        related_name="sms_postfix_field",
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
        db_table = table_prefix + "sms_postfix"
        verbose_name = '后置测试'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

