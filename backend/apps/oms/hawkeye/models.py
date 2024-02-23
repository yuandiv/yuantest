# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix

"""测试设备对象"""


class Hawkeye(CoreModel):
    device = models.ForeignKey(to='oms.Device',
                               related_name="oms_hawkeye_device",
                               on_delete=models.DO_NOTHING,
                               db_constraint=False,
                               verbose_name="设备信息")
    log = models.CharField(verbose_name="监控日志")
    time = models.DateTimeField(help_text="上报时间")
    status = models.CharField(default="0",
                              max_length=32,
                              verbose_name="状态"
                              )

    def __str__(self) -> str:
        return '%s(%s)' % (self.device.ip, self.info)

    class Meta:
        db_table = table_prefix + "oms_hawkeye"
        verbose_name = '鹰眼监控'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)
