from django.db import models
from core.models import CoreModel, table_prefix
import reversion

"""产品版本对象"""


@reversion.register()
class Version(CoreModel):
    product = models.ForeignKey(
        null=True,
        blank=True,
        to='pms.Product',
        related_name="version_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息",
        help_text="产品信息"
    )
    owner = models.ForeignKey(
        null=True,
        blank=True,
        to='sys.Users',
        related_name="version_owner_set",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
    )
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='Version',
        related_name="version_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父版本",
        help_text="父版本"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="版本名称",
        help_text="版本名称"
    )
    source = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="源码地址",
        help_text="源码地址"
    )
    download = models.CharField(
        null=True,
        blank=True,
        max_length=256,
        verbose_name="下载地址",
        help_text="下载地址"
    )

    def __str__(self) -> str:
        return self.name

    class Meta:
        unique_together = (('product', 'name'),)
        db_table = table_prefix + "pms_version"
        verbose_name = '版本管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)
