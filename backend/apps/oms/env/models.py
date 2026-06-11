# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
import reversion


@reversion.register()
class Env(CoreModel):
    name = models.CharField(
        max_length=128, verbose_name="环境名称", help_text="环境名称"
    )
    topo = models.CharField(
        max_length=128, verbose_name="网络拓扑", help_text="网络拓扑"
    )
    hosts = models.ManyToManyField(
        blank=True,
        to="oms.Host",
        related_name="env_set",
        db_constraint=False,
        verbose_name="主机名称",
    )
    nodes = models.ManyToManyField(
        blank=True,
        to="oms.Host",
        related_name="node_env_set",
        db_constraint=False,
        verbose_name="执行节点",
    )

    @property
    def enabled_hosts(self):
        """
        返回主机列表
        """
        enabled_hosts = []
        hosts = self.hosts.all()
        for host in hosts:
            if host.enable == "0":
                enabled_hosts.append(
                    {
                        "ip": host.address,
                        "os": host.os,
                        "type": host.type,
                        "username": host.username,
                        "password": host.password,
                    }
                )
        return enabled_hosts

    class Meta:
        db_table = table_prefix + "oms_env"
        verbose_name = "环境管理"
        verbose_name_plural = verbose_name
        ordering = ("-update_time",)

    def __str__(self) -> str:
        return self.name
