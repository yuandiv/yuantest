from django.db import models
from api.utils.models import CoreModel, table_prefix

class Router(models.Model):
    parent = models.IntegerField(default=1,  verbose_name="上级菜单", null=True, blank=True, help_text="上级菜单")
    alwaysShow = models.BooleanField(default=True,null=True, blank=True, verbose_name="是否一直展示", help_text="是否一直展示")
    hidden = models.BooleanField(default=True, verbose_name="是否隐藏", help_text="是否隐藏")
    component = models.CharField(max_length=64, verbose_name="组件信息", help_text="组件信息")
    name = models.CharField(max_length=64, verbose_name="路由名称", help_text="路由名称")
    path = models.CharField(max_length=64, verbose_name="路由地址", help_text="路由地址")
    redirect = models.CharField(max_length=64, null=True, blank=True,  verbose_name="重定向信息", help_text="重定向信息")
    noCache = models.BooleanField(default=True, verbose_name="缓存设置", help_text="缓存设置")
    title = models.CharField(default=None,max_length=64, verbose_name="", help_text="菜单名称")
    icon = models.CharField(default=None,max_length=64, verbose_name="菜单图标", help_text="菜单图标")
    link = models.CharField(default=None,max_length=64, null=True, blank=True, verbose_name="菜单链接", help_text="菜单链接")
    sort = models.IntegerField(default=1, verbose_name="显示排序", null=True, blank=True, help_text="显示排序")
    class Meta:
        db_table = table_prefix + "system_router"
        verbose_name = '路由表'
        verbose_name_plural = verbose_name
        ordering = ('sort',)