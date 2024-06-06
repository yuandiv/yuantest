# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
import reversion


@reversion.register()
class Env(CoreModel):
    name = models.CharField(
        max_length=128,
        verbose_name="环境名称",
        help_text="环境名称"
    )
    tags = models.CharField(
        max_length=50,
        default="0",
        verbose_name="标签",
        help_text="标签"
    )

    @property
    def enabled_devices(self):
        """
        返回设备列表
        """
        enabled_devices = []
        devices = self.device_set.all()
        for device in devices:
            if (device.enable == '0'):
                enabled_devices.append({
                    'ip': device.ip,
                    'os': device.os,
                    'type': device.type,
                    'username': device.username,
                    'password': device.password
                })
        return enabled_devices

    class Meta:
        db_table = table_prefix + "oms_env"
        verbose_name = '环境管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

    def __str__(self) -> str:
        return self.name
