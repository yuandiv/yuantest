from django.db import models
from api.utils.models import CoreModel, table_prefix

class DictType(CoreModel):
    name = models.CharField(max_length=100, blank=True,null=True, verbose_name="名称", help_text="名称")
    type = models.CharField(max_length=100, verbose_name="类型", help_text="类型")
    params = models.CharField(max_length=100, blank=True,null=True, verbose_name="参数", help_text="参数")
    remark = models.CharField(max_length=2000, blank=True, null=True, verbose_name="备注", help_text="备注")
    search = models.CharField(max_length=100, blank=True,null=True, verbose_name="查询", help_text="查询")
    status = models.CharField(max_length=100, blank=True,null=True, verbose_name="状态", help_text="状态")
    sort = models.IntegerField(default=1, verbose_name="排序", null=True, blank=True, help_text="排序")

    class Meta:
        db_table = table_prefix + 'system_dict_type'
        verbose_name = "字典类型表"
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)

class DictData(CoreModel):
    type = models.CharField(max_length=100, default='', verbose_name="类型", help_text="类型")
    cssClass = models.CharField(max_length=100, blank=True,null=True, verbose_name="CSS", help_text="CSS")
    default = models.BooleanField(default=True, blank=True,null=True, verbose_name="默认状态", help_text="默认状态")
    dictCode = models.IntegerField(default=0, blank=True,null=True, verbose_name="代码", help_text="代码")
    dictLabel = models.CharField(max_length=100, blank=True,null=True, verbose_name="描述", help_text="描述")
    sort = models.CharField(max_length=100, blank=True,null=True, verbose_name="排序", help_text="排序")
    dictValue = models.CharField(max_length=100, blank=True,null=True, verbose_name="值", help_text="值")
    isDefault = models.CharField(max_length=100, blank=True,null=True, verbose_name="是否默认", help_text="是否默认")
    listClass = models.CharField(max_length=100, blank=True,null=True, verbose_name="类列表", help_text="类列表")
    remark = models.CharField(max_length=2000, blank=True, null=True, verbose_name="备注", help_text="备注")
    status = models.CharField(max_length=100, blank=True,null=True, verbose_name="状态", help_text="状态")

    class Meta:
        db_table = table_prefix + 'system_dict_data'
        verbose_name = "字典表"
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)