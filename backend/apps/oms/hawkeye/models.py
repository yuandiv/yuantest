# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix

"""测试设备对象"""


class Hawkeye(CoreModel):
    device = models.ForeignKey(to='oms.Device',
                               related_name="hawkeye_set",
                               on_delete=models.DO_NOTHING,
                               db_constraint=False,
                               verbose_name="设备信息")
    log = models.TextField(verbose_name="监控日志")

    def __str__(self) -> str:
        return '%s(%s)' % (self.device.ip, self.log)

    class Meta:
        db_table = table_prefix + "oms_hawkeye"
        verbose_name = '鹰眼监控'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)
