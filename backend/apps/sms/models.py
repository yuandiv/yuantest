# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
import reversion

"""协议文件夹"""


class ProtocolFolder(CoreModel):
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='ProtocolFolder',
        related_name="sms_protocol_folder_parent",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父文件夹",
        help_text="父文件夹"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="文件夹名称",
        help_text="文件夹名称"
    )

    class Meta:
        unique_together = (('parent', 'name'))
        db_table = table_prefix + "sms_protocol_folder"
        verbose_name = '协议文件夹'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""协议类型"""


class ProtocolType(CoreModel):
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='ProtocolFolder',
        related_name="sms_protocol_type_parent",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="文件夹",
        help_text="文件夹"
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
        unique_together = (('parent', 'name'))
        db_table = table_prefix + "sms_protocol_type"
        verbose_name = '协议类型'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""协议字段"""


@reversion.register()
class ProtocolField(CoreModel):
    parent = models.ForeignKey(
        to='ProtocolType',
        related_name="sms_protocol_field_parent",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="协议名称",
        help_text="协议名称"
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
        unique_together = (('parent', 'name'))
        db_table = table_prefix + "sms_protocol_field"
        verbose_name = '协议字段'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)


"""接口对象"""


@reversion.register()
class Interface(CoreModel):
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='Interface',
        related_name="sms_interface_parent",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父节点",
        help_text="父节点"
    )
    mode = models.CharField(
        default='X',
        max_length=64,
        verbose_name="节点模型",
        help_text="节点模型"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="节点名称",
        help_text="节点名称"
    )
    method = models.CharField(
        default='GET',
        max_length=256,
        verbose_name="请求方式",
        help_text="请求方式"
    )
    url = models.CharField(
        default='localhost',
        max_length=256,
        verbose_name="请求地址",
        help_text="请求地址"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        unique_together = (('parent', 'name'))
        db_table = table_prefix + "sms_interface"
        verbose_name = '接口管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)
