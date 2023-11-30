# -*- coding: utf-8 -*-

import ast
from .utils.formatter import *
from .utils.generater import *
from .utils.jsonmgr import *
from core.response import JsonResponse
from rest_framework.permissions import AllowAny
from rest_framework.views import APIView


class GeneralView(APIView):
    """常用工具"""
    permission_classes = [AllowAny]

    def post(self, request, *args, **kwargs):
        try:
            type = request.data.get('type')
            inputs = request.data.get('input')
            keyword = request.data.get('keyword')
            execution = request.data.get('execution')
            if (type == 'single'):
                data = eval(execution)(inputs, **keyword)
            else:
                data = list(map(lambda x: eval(execution)
                            (x), ast.literal_eval(inputs)))
            return JsonResponse(data=data, msg="运行成功")
        except Exception as ex:
            return JsonResponse(code=500, data=[], msg=f"运行失败：{str(ex)}")
