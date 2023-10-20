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
        related_name="oms_device_owner",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="设备名称",
        help_text="设备名称"
    )
    number = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="设备型号",
        help_text="设备型号"
    )
    ip = models.CharField(
        unique=True,
        max_length=32,
        verbose_name="设备IP",
        help_text="设备IP"
    )
    port = models.IntegerField(
        default=22,
        verbose_name="端口号",
        help_text="端口号"
    )
    username = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="用户名",
        help_text="用户名"
    )
    password = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="密码",
        help_text="密码"
    )
    os = models.CharField(
        max_length=200,
        verbose_name="操作系统",
        help_text="操作系统"
    )
    login_type = models.CharField(
        max_length=50,
        default='0',
        verbose_name="登录类型",
        help_text="登录类型"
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
    type = models.SmallIntegerField(
        default=0,
        choices=TYPE_CHOICES,
        verbose_name="验证方式",
        help_text="验证方式"
    )

    def __str__(self) -> str:
        return '%s(%s)' % (self.name, self.ip)

    class Meta:
        db_table = table_prefix + "oms_device"
        verbose_name = '设备管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)
