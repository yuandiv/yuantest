# -*- coding: utf-8 -*-

from rest_framework.permissions import AllowAny
from rest_framework.views import APIView
from core.response import JsonResponse
from utils.converter import *
import ast


class SwitchView(APIView):
    """退出接口"""
    permission_classes = [AllowAny]

    def post(self, request, *args, **kwargs):
        convertor = request.data.get('convertor')
        inputstr = request.data.get('input')
        inputobj = ast.literal_eval(inputstr)
        if(isinstance(inputobj,list)):
            data = list(map(lambda x : eval(convertor)(literal_eval(x)),inputobj))
        else:
            data = []
        return JsonResponse(data=data)
