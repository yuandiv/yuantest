# -*- coding: utf-8 -*-

from django.db.models import Q
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.utils.models import get_all_models_objects
from api.system.config.serializers import *
from api.system.config.filters import *
from api.system.models import Config

class ConfigViewSet(CustomModelViewSet):
    """
    系统配置接口
    list:查询
    create:新增
    update:修改
    retrieve:详情
    destroy:删除
    """
    queryset = Config.objects.order_by('sort', 'create_time')
    serializer_class = ConfigChinldernSerializer
    create_serializer_class = ConfigCreateSerializer
    retrieve_serializer_class = ConfigChinldernSerializer
    # filter_fields = ['id','parent']
    filter_class = ConfigFilter

    def save_content(self, request):
        body = request.data
        data_mapping = {item['id']: item for item in body}
        for obj_id, data in data_mapping.items():
            instance_obj = Config.objects.filter(id=obj_id).first()
            if instance_obj is None:
                # return Config.objects.create(**data)
                serializer = ConfigCreateSerializer(data=data)
            else:
                serializer = ConfigCreateSerializer(instance_obj, data=data)
            if serializer.is_valid(raise_exception=True):
                serializer.save()
        return JsonResponse(msg="保存成功")

    def get_association_table(self, request):
        """
        获取所有的model及字段信息
        """
        res = [ele.get('table') for ele in get_all_models_objects().values()]
        return JsonResponse(msg="获取成功", data=res)

    def get_table_data(self, request,pk):
        """
        动态获取关联表的数据
        """
        instance = Config.objects.filter(id=pk).first()
        if instance is None:
            return JsonResponse(msg="查询出错了~")
        setting = instance.setting
        if setting is None:
            return JsonResponse(msg="查询出错了~")
        table = setting.get('table') #获取model名
        model = get_all_models_objects(table).get("object", {})
        # 自己判断一下不存在
        queryset = model.objects.values()
        body = request.query_params
        search_value = body.get('search', None)
        if search_value:
            search_fields = setting.get('searchField')
            filters = Q()
            filters.connector = 'OR'
            for item in search_fields:
                filed = '{0}__icontains'.format(item.get('field'))
                filters.children.append((filed, search_value))
            queryset = model.objects.filter(filters).values()
        page = self.paginate_queryset(queryset)
        if page is not None:
            return self.get_paginated_response(queryset)
        return JsonResponse(msg="获取成功", data=queryset, total=len(queryset))


    def get_relation_info(self,request):
        """
        查询关联的模板信息
        """
        body = request.query_params
        var_name = body.get('varName',None)
        table = body.get('table',None)
        instance = Config.objects.filter(key=var_name,setting__table=table).first()
        if instance is None:
            return JsonResponse(msg="未获取到关联信息")
        relation_id = body.get('relationIds', None)
        relationIds = []
        if relation_id is None:
            return JsonResponse(msg="未获取到关联信息")
        if instance.form_item_type in [13]:
            relationIds = [relation_id]
        elif instance.form_item_type in [14]:
            relationIds = relation_id.split(',')
        queryset = Config.objects.filter(value__in=relationIds).first()
        if queryset is None:
            return JsonResponse(msg="未获取到关联信息")
        serializer = ConfigChinldernSerializer(queryset.parent)
        return JsonResponse(msg="查询成功",data=serializer.data)
