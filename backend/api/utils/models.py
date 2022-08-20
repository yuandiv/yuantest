# -*- coding: utf-8 -*-

import uuid
from django.apps import apps
from django.db import models

from application import settings

table_prefix = settings.TABLE_PREFIX  # 数据库表名前缀


class CoreModel(models.Model):
    """
    核心标准抽象模型模型,可直接继承使用
    增加审计字段, 覆盖字段时, 字段名称请勿修改, 必须统一审计字段名称
    """
    id = models.BigAutoField(primary_key=True, help_text="Id", verbose_name="Id")
    # uuid = models.UUIDField(default=uuid.uuid1(),help_text="UUID", verbose_name="UUID")
    creator = models.ForeignKey(to=settings.AUTH_USER_MODEL, related_query_name='creator_query', null=True,verbose_name='创建人', help_text="创建人", on_delete=models.SET_NULL, db_constraint=False)
    createTime = models.DateTimeField(auto_now_add=True, null=True, blank=True, help_text="创建时间",verbose_name="创建时间")
    updateTime = models.DateTimeField(auto_now=True, null=True, blank=True, help_text="修改时间", verbose_name="修改时间")
    modifier = models.CharField(max_length=256, null=True, blank=True, help_text="修改人", verbose_name="修改人")
    # modifier = models.ForeignKey(to=settings.AUTH_USER_MODEL, null=True, blank=True, help_text="修改人", verbose_name="修改人",on_delete=models.SET_NULL, db_constraint=False)
    dept_belong_id = models.CharField(max_length=255, help_text="数据归属部门", null=True, blank=True, verbose_name="数据归属部门")
    status = models.CharField(max_length=32, default="0", verbose_name="状态", help_text="状态")
    sort = models.IntegerField(default=1, verbose_name="显示排序", null=True, blank=True, help_text="显示排序")
    searchValue = models.CharField(max_length=256, blank=True, null=True, verbose_name="查询", help_text="查询")
    params = models.CharField(max_length=256, null=True, blank=True, verbose_name ="参数", help_text="参数")    
    remark = models.TextField(null=True, blank=True, verbose_name="备注信息", help_text="备注信息")

    class Meta:
        abstract = True
        verbose_name = '核心模型'
        verbose_name_plural = verbose_name


def get_all_models_objects(model_name=None):
    """
    获取所有 models 对象
    :return: {}
    """
    settings.ALL_MODELS_OBJECTS = {}
    if not settings.ALL_MODELS_OBJECTS:
        all_models = apps.get_models()
        for item in list(all_models):
            table = {
                "tableName": item._meta.verbose_name,
                "table": item.__name__,
                "tableFields": []
            }
            for field in item._meta.fields:
                fields = {
                    "title": field.verbose_name,
                    "field": field.name
                }
                table['tableFields'].append(fields)
            settings.ALL_MODELS_OBJECTS.setdefault(item.__name__, {"table": table, "object": item})
    if model_name:
        return settings.ALL_MODELS_OBJECTS[model_name] or {}
    return settings.ALL_MODELS_OBJECTS or {}