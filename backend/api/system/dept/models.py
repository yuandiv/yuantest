from django.db import models
from api.utils.models import CoreModel, table_prefix

class Dept(CoreModel):
    name = models.CharField(max_length=64, verbose_name="部门名称", help_text="部门名称")
    sort = models.IntegerField(default=1, verbose_name="显示排序", help_text="显示排序")
    owner = models.CharField(max_length=32, verbose_name="负责人", null=True, blank=True, help_text="负责人")
    phone = models.CharField(max_length=32, verbose_name="联系电话", null=True, blank=True, help_text="联系电话")
    email = models.EmailField(max_length=32, verbose_name="邮箱", null=True, blank=True, help_text="邮箱")
    status =  models.CharField(max_length=32, verbose_name="部门状态", null=True, blank=True, help_text="部门状态")
    params = models.CharField(max_length=100, verbose_name="参数", blank=True,null=True, help_text="参数")
    ancestors = models.CharField(max_length=100, verbose_name="参数", blank=True,null=True, help_text="参数")
    parent = models.ForeignKey(to='Dept', on_delete=models.CASCADE, default=None, verbose_name="上级部门",db_constraint=False, null=True, blank=True, help_text="上级部门")
    search = models.CharField(max_length=100, blank=True,null=True, verbose_name="查询", help_text="查询")
    remark = models.TextField(verbose_name="备注", null=True, blank=True,help_text="备注",)

    class Meta:
        db_table = table_prefix + "system_dept"
        verbose_name = '部门表'
        verbose_name_plural = verbose_name
        ordering = ('sort',)