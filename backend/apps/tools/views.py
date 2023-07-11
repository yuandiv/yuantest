# -*- coding: utf-8 -*-

from rest_framework.permissions import AllowAny
from rest_framework.views import APIView
from core.response import JsonResponse
from utils.converter import *
import ast


class GeneralView(APIView):
    """常用工具"""
    permission_classes = [AllowAny]

    def post(self, request, *args, **kwargs):
        execution = request.data.get('execution')
        input_str = request.data.get('input')
        input_obj = ast.literal_eval(input_str)
        if(isinstance(input_obj,list)):
            data = list(map(lambda x : eval(execution)(literal_eval(x)),input_obj))
        else:
            data = []
        return JsonResponse(data=data)
