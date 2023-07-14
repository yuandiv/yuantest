# -*- coding: utf-8 -*-

import ast
from .utils.formatter import *
from .utils.generater import *
from core.response import JsonResponse
from rest_framework.permissions import AllowAny
from rest_framework.views import APIView

class GeneralView(APIView):
    """常用工具"""
    permission_classes = [AllowAny]

    def post(self, request, *args, **kwargs):
        execution = request.data.get('execution')
        input_str = request.data.get('input').strip(',')
        input_obj = input_str.split(',')
        try:
            data = list(map(lambda x : eval(execution)(ast.literal_eval(x)),input_obj))
            return JsonResponse(data=data,msg="运行成功")
        except Exception as ex:
            return JsonResponse(code=500,data=[], msg=f"运行失败：{str(ex)}")
