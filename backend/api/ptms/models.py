# -*- coding: utf-8 -*-

from cProfile import label
import os
import hashlib
from django.db import models
from api.utils.models import CoreModel, table_prefix


class ProtocolType(CoreModel):
    name = models.CharField(max_length=64,verbose_name="协议名称", help_text="协议名称")
    type = models.CharField(max_length=128, null=True, blank=True, verbose_name="协议类别", help_text="协议类别")
    desc = models.CharField(max_length=256, null=True, blank=True, verbose_name="协议描述", help_text="协议描述")

    class Meta:
        db_table = table_prefix + "ptms_protocol_type"
        verbose_name = '协议信息表'
        verbose_name_plural = verbose_name
        ordering = ('id',)

class ProtocolField(CoreModel):
    protocol = models.ForeignKey(to='ProtocolType',default=0, on_delete=models.PROTECT, verbose_name="网络协议",db_constraint=False, help_text="网络协议") 
    name = models.CharField(max_length=128, verbose_name="字段名称", help_text="字段名称")    
    type = models.CharField(max_length=128, null=True, blank=True, verbose_name="字段类型", help_text="字段类型")
    tags = models.CharField(max_length=128, null=True, blank=True, verbose_name="字段标签", help_text="字段标签")
    tshark = models.CharField(max_length=256, null=True, blank=True, verbose_name="过滤条件", help_text="过滤条件")
    length = models.IntegerField(default=0, null=True, blank=True, verbose_name="字段长度", help_text="字段长度")
    desc = models.CharField(max_length=256, null=True, blank=True, verbose_name="字段描述", help_text="字段描述")
    istl = models.CharField(max_length=32, default="0", verbose_name="是否通联", help_text="是否通联")
    issx = models.CharField(max_length=32, default="0", verbose_name="是否筛选", help_text="是否筛选")

    class Meta:
        db_table = table_prefix + "ptms_protocol_field"
        verbose_name = '字段信息表'
        verbose_name_plural = verbose_name
        ordering = ('id',)

class TestCase(CoreModel):
    field = models.ForeignKey(to='ProtocolField', on_delete=models.PROTECT, verbose_name="协议字段",db_constraint=False, help_text="协议字段") 
    pcap = models.CharField(null=True, blank=True, max_length=256, verbose_name="Pcap路径", help_text="Pcap路径")
    value = models.TextField(null=True, blank=True, verbose_name="字段值", help_text="字段值")

    class Meta:
        db_table = table_prefix + "ptms_testcase"
        verbose_name = '用例信息表'
        verbose_name_plural = verbose_name
        ordering = ('id',)

class TestLog(CoreModel):
    testcase = models.ForeignKey(to='TestCase', on_delete=models.CASCADE, verbose_name="测试用例",db_constraint=False, help_text="测试用例") 
    result = models.CharField(max_length=32, default="0", verbose_name="执行结果", help_text="执行结果")
    actual = models.TextField(verbose_name="实际值", help_text="实际值")
    detail = models.TextField(verbose_name="详细日志", help_text="详细日志")

    class Meta:
        db_table = table_prefix + "ptms_testlog"
        verbose_name = '执行日志表'
        verbose_name_plural = verbose_name
        ordering = ('id',)


