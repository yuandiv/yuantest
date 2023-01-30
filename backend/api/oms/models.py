# -*- coding: utf-8 -*-

from pickle import TRUE
from django.db import models
from api.utils.models import CoreModel, table_prefix

"""测试设备对象"""


class Device(CoreModel):
    owner = models.ForeignKey(
        null=True,
        blank=True,
        to='system.Users',
        related_name="dms_device",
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
        max_length=32,
        verbose_name="设备IP",
        help_text="设备IP"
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
    loginType = models.CharField(
        max_length=50,
        default='0',
        verbose_name="登录类型",
        help_text="登录类型"
    )

    class Meta:
        db_table = table_prefix + "dms_device"
        verbose_name = '测试环境信息表'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)
