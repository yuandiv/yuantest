from django.db import models
from core.models import CoreModel, table_prefix
import reversion

"""测试需求对象"""


@reversion.register()
class Requirement(CoreModel):
    product = models.ForeignKey(
        to='pms.Product',
        related_name="requirement_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="产品信息"
    )
    module = models.ForeignKey(
        null=True,
        blank=True,
        to='pms.Module',
        related_name="requirement_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="模块信息"
    )
    version = models.ForeignKey(
        null=True,
        blank=True,
        to='pms.Version',
        related_name="requirement_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="版本信息"
    )
    owner = models.ForeignKey(
        to='sys.Users',
        related_name="requirement_owner_set",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="负责人",
        help_text="负责人"
    )
    reviewers = models.ManyToManyField(
        to='sys.Users',
        related_name="requirement_reviewers_set",
        db_constraint=False,
        verbose_name="评审人",
        help_text="评审人"
    )
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='Requirement',
        related_name="requirement_set",
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="父需求",
        help_text="父需求"
    )
    closed_by = models.ForeignKey(
        null=True,
        blank=True,
        to='sys.Users',
        related_name="requirement_closed_by_set",
        on_delete=models.DO_NOTHING,
        db_constraint=False,
        verbose_name="关闭人",
        help_text="关闭人"
    )
    name = models.CharField(
        max_length=128,
        verbose_name="需求名称",
        help_text="需求名称"
    )
    origin = models.CharField(
        max_length=50,
        default="0",
        verbose_name="需求来源",
        help_text="需求来源"
    )
    classify = models.CharField(
        max_length=50,
        default="0",
        verbose_name="需求分类",
        help_text="需求分类"
    )
    priority = models.CharField(
        max_length=50,
        default="0",
        verbose_name="优先级",
        help_text="优先级"
    )
    closed_type = models.CharField(
        max_length=50,
        default="0",
        verbose_name="需求关闭类型",
        help_text="需求关闭类型"
    )
    desc = models.TextField(
        verbose_name="需求描述",
        help_text="需求描述"
    )
    criteria = models.TextField(
        verbose_name="验收标准",
        help_text="验收标准"
    )

    class Meta:
        unique_together = (('product', 'name'),)
        db_table = table_prefix + "pms_requirement"
        verbose_name = '需求管理'
        verbose_name_plural = verbose_name
        ordering = ('-update_time',)

    def __str__(self) -> str:
        return self.name
