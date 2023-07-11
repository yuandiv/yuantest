# -*- coding: utf-8 -*-

import ast
from .utils.default import *
from core.response import JsonResponse
from rest_framework.permissions import AllowAny
from rest_framework.views import APIView

class GeneralView(APIView):
    """常用工具"""
    permission_classes = [AllowAny]

    def post(self, request, *args, **kwargs):
        execution = request.data.get('execution')
        input_str = request.data.get('input')
        input_obj = ast.literal_eval(input_str)
        if(isinstance(input_obj,list)):
            data = list(map(lambda x : eval(execution)(ast.literal_eval(x)),input_obj))
        else:
            data = []
        return JsonResponse(data=data)
