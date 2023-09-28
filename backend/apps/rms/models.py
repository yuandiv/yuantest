# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
import reversion


"""协议类型"""


class ProtocolType(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="rms_protocol_product",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="协议名称",
        help_text="协议名称"
    )
    type = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="协议类别",
        help_text="协议类别"
    )
    name_cn = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="中文名称",
        help_text="中文名称"
    )
    name_en = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="英文名称",
        help_text="英文名称"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        unique_together = (('product', 'name'),)
        db_table = table_prefix + "rms_protocol_type"
        verbose_name = '协议类型'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""协议字段"""


@reversion.register()
class ProtocolField(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="rms_protocol_field_product",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    protocol = models.ForeignKey(
        to='ProtocolType',
        related_name="rms_protocol_field_protocol",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议名称"
    )
    name_cn = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="中文名称",
        help_text="中文名称"
    )
    name_en = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="英文名称",
        help_text="英文名称"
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
        unique_together = (('product', 'protocol', 'name'),)
        db_table = table_prefix + "rms_protocol_field"
        verbose_name = '协议字段'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""报文类型"""


class PacketType(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="rms_packet_product",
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
        unique_together = (('product', 'name'),)
        db_table = table_prefix + "rms_packet_type"
        verbose_name = '报文类型'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""协议字段"""


@reversion.register()
class PacketField(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="rms_packet_field_product",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="所属产品"
    )
    packet = models.ForeignKey(
        to='PacketType',
        related_name="rms_packet_field_packet",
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
        unique_together = (('product', 'packet', 'name'),)
        db_table = table_prefix + "rms_packet_field"
        verbose_name = '报文字段'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

"""样本管理"""

class Sample(CoreModel):
    name = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="名称",
        help_text="名称"
    )
    type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="样本类型",
        help_text="样本类型"
    )
    percentage = models.IntegerField(
        default=0,
        verbose_name="分析进度",
        help_text="分析进度"
    )
    run_time = models.DateTimeField(
        null=True,
        blank=True,
        help_text="启动时间",
        verbose_name="启动时间"
    )
    finished = models.DateTimeField(
        null=True,
        blank=True,
        help_text="完成时间",
        verbose_name="完成时间"
    )
    files = models.ManyToManyField(
        to='sys.FileList',
        related_name="rms_sample_filelist",
        db_constraint=False,
        verbose_name="文件列表"
    )
    class Meta:
        db_table = table_prefix + 'rms_sample'
        verbose_name = '样本管理'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)