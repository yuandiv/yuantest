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
    def enabled_hosts(self):
        """
        返回执行机列表
        """
        enabled_hosts = []
        hosts = self.host_set.all()
        for host in hosts:
            if (host.enable == '0'):
                enabled_hosts.append({
                    'ip': host.ip,
                    'os': host.os,
                    'type': host.type,
                    'username': host.username,
                    'password': host.password
                })
        return enabled_hosts

    class Meta:
        db_table = table_prefix + "oms_env"
        verbose_name = '环境管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

    def __str__(self) -> str:
        return self.name
