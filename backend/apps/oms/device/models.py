# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix

"""测试设备对象"""


class Device(CoreModel):
    TYPE_CHOICES = (
        (0, "密码验证"),
        (1, "私钥验证"),
    )
    owner = models.ForeignKey(
        null=True,
        blank=True,
        to='sys.Users',
        related_name="device_owner_set",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人"
    )
    env = models.ForeignKey(
        to='oms.Env',
        related_name='device_set',
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="环境信息"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="设备名称"
    )
    number = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="设备型号"
    )
    ip = models.CharField(
        unique=True,
        max_length=32,
        verbose_name="设备IP"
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
        verbose_name="设备类型"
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
        return '%s(%s)' % (self.name, self.ip)

    class Meta:
        db_table = table_prefix + "oms_device"
        verbose_name = '设备管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)
