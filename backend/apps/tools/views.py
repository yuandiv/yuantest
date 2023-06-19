# -*- coding: utf-8 -*-

from rest_framework.permissions import AllowAny
from rest_framework.views import APIView
from core.response import JsonResponse
from utils.converter import *


class SwitchView(APIView):
    """退出接口"""
    permission_classes = [AllowAny]

    def post(self, request, *args, **kwargs):
        convertor = request.data.get('convertor')
        content = request.data.get('input')
        data = eval(convertor)(content)
        return JsonResponse(data=data,msg="转换成功")
