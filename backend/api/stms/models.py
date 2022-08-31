# -*- coding: utf-8 -*-

from django.db import models
from api.utils.models import CoreModel, table_prefix

class Protocol(CoreModel):
    name = models.CharField(unique=True, max_length=256,verbose_name="协议名称", help_text="协议名称")
    type = models.CharField(max_length=256, null=True,blank=True, verbose_name="协议类别", help_text="协议类别")
    desc = models.CharField(max_length=256, null=True,blank=True, verbose_name="协议描述", help_text="协议描述")

    class Meta:
        db_table = table_prefix + "stms_protocol"
        verbose_name = '协议信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)

class PField(CoreModel):
    protocol = models.ForeignKey(to='Protocol', on_delete=models.PROTECT, db_constraint=False, verbose_name="网络协议", help_text="网络协议")
    name = models.CharField(max_length=256, verbose_name="字段名称", help_text="字段名称")
    sdx = models.CharField(max_length=256, null=True, blank=True, verbose_name="字段别名", help_text="字段别名")
    type = models.CharField(max_length=256, null=True, blank=True, verbose_name="字段类型", help_text="字段类型")
    length = models.IntegerField(null=True, blank=True, verbose_name="字段长度", help_text="字段长度")
    desc = models.CharField(max_length=256, null=True, blank=True, verbose_name="字段描述", help_text="字段描述")
    tshark = models.CharField(max_length=256, null=True, blank=True, verbose_name="过滤条件", help_text="过滤条件")
    demo = models.TextField(null=True, blank=True, verbose_name="字段示例", help_text="字段示例")
    isjx = models.CharField(max_length=256, default="Y", verbose_name="是否解析", help_text="是否解析")
    istl = models.CharField(max_length=256, default="N", verbose_name="是否通联", help_text="是否通联")
    issx = models.CharField(max_length=256, default="N", verbose_name="是否筛选", help_text="是否筛选")

    class Meta:
        db_table = table_prefix + "stms_pfield"
        verbose_name = '字段信息表'
        verbose_name_plural = verbose_name
        ordering = ('-createTime',)
