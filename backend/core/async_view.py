# -*- coding: utf-8 -*-

import asyncio
from asgiref.sync import sync_to_async
from rest_framework.views import APIView


class AsyncAPIView(APIView):
    """
    支持 async handler 的 APIView 基类。

    解决 DRF APIView 在 ASGI 环境下的两个问题：
    1. dispatch 是同步方法，无法正确 await async handler
    2. JWT 等同步认证在 async 上下文中触发 SynchronousOnlyOperation

    用法：将需要 async handler 的视图继承此类即可，其余与 APIView 一致。
    """

    async def dispatch(self, request, *args, **kwargs):
        self.args = args
        self.kwargs = kwargs
        request = self.initialize_request(request, *args, **kwargs)
        self.request = request
        self.headers = self.default_response_headers

        try:
            # 认证、权限、内容协商等同步操作放到线程中执行
            await sync_to_async(self.initial)(request, *args, **kwargs)

            if request.method.lower() in self.http_method_names:
                handler = getattr(self, request.method.lower(),
                                  self.http_method_not_allowed)
            else:
                handler = self.http_method_not_allowed

            # 正确 await async handler
            response = handler(request, *args, **kwargs)
            if asyncio.iscoroutine(response):
                response = await response

        except Exception as exc:
            response = self.handle_exception(exc)

        self.response = self.finalize_response(request, response, *args, **kwargs)
        return self.response
