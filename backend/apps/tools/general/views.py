# -*- coding: utf-8 -*-

from core.response import JsonResponse
from rest_framework.permissions import AllowAny
from rest_framework.views import APIView
from apps.tools.tasks import run_genenal_task


class GeneralView(APIView):
    """常用工具"""
    permission_classes = [AllowAny]

    def post(self, request, *args, **kwargs):
        try:
            strin = request.data.get('strin')
            user_id = request.data.get('userId')
            func_name = request.data.get('funcName')
            func_params = request.data.get('funcParams')
            run_genenal_task(func_name, func_params, strin, user_id)
            return JsonResponse(msg="运行成功")
        except Exception as ex:
            return JsonResponse(code=500, data=[], msg=f"运行失败：{str(ex)}")
