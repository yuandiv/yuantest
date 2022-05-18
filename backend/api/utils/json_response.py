# -*- coding: utf-8 -*-

from rest_framework.response import Response


class JsonResponse(Response):
    """
    返回JSON格式，当`paging`为True时，采用分页形式返回
    """

    def __init__(self, paging=False,code=200, data=None, msg='操作成功', status=None, template_name=None, headers=None, exception=False,
                 content_type=None, page=1, limit=1, total=1):
        result = {
            "code": code,
            "data": data,
            "msg": msg
        }
        if(paging):
            result["data"] = {
                "page": page,
                "limit": limit,
                "total": total,
                "data": data
            },
        super().__init__(data=result, status=status, template_name=template_name,
                         headers=headers, exception=exception, content_type=content_type)
