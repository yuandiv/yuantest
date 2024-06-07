# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix

"""测试主机对象"""


class Host(CoreModel):
    TYPE_CHOICES = (
        (0, "密码验证"),
        (1, "私钥验证"),
    )
    name = models.CharField(
        max_length=128,
        verbose_name="主机名称"
    )
    number = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="主机型号"
    )
    address = models.CharField(
        unique=True,
        max_length=32,
        verbose_name="主机地址"
    )
    port = models.IntegerField(
        default=22,
        verbose_name="端口号"
    )
    username = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="用户名"
    )
    password = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="密码"
    )
    os = models.CharField(
        max_length=200,
        verbose_name="操作系统"
    )
    type = models.CharField(
        max_length=50,
        default='0',
        verbose_name="主机类型"
    )
    enable = models.CharField(
        max_length=50,
        default='0',
        verbose_name="是否启用"
    )
    pkey = models.CharField(
        null=True,
        blank=True,
        max_length=255,
        verbose_name="私钥"
    )
    pkey_passwd = models.CharField(
        null=True,
        blank=True,
        max_length=255,
        verbose_name="私钥密码",
    )
    vtype = models.SmallIntegerField(
        default=0,
        choices=TYPE_CHOICES,
        verbose_name="验证方式"
    )

    def __str__(self) -> str:
        return '%s(%s)' % (self.name, self.address)

    class Meta:
        db_table = table_prefix + "oms_host"
        verbose_name = '主机管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)
