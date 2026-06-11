# -*- coding: utf-8 -*-

import socket
import time
import asyncssh
import asyncio
from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from rest_framework import status
from .models import Host, HostManager
from .serializers import *
from .resources import *
from .filters import *


class HostViewSet(CustomModelViewSet):
    """
    主机管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = Host.objects.all()
    serializer_class = HostSerializer
    filterset_class = HostFilterSet
    import_resources = HostResouces
    export_resources = HostResouces

    # 自定义action: 申请主机
    @action(detail=False, methods=["POST"])
    def achieve(self, request, *args, **kwargs):
        try:
            filters = {
                "address": request.data.get("address"),
                "number": request.data.get("number"),
                "os": request.data.get("os"),
                "type": request.data.get("type"),
            }
            # 清除未指定或空值的过滤项
            filters = {k: v for k, v in filters.items() if v is not None}
            tags = request.data.get("tags")  # tags是一个标签列表
            if tags:
                filters["tags__name__in"] = tags.split(
                    ","
                )  # 调整此处根据你的模型实际情况
            host = HostManager.achieve_host(filters=filters)
            # 记录操作审计日志
            _log_host_operation(request, host, "申请主机")
            return JsonResponse(
                msg=f"Host {host.name} has been successfully allocated.",
                status=status.HTTP_200_OK,
                data=HostSerializer(host, many=False, request=request).data,
            )
        except ValueError as e:
            return JsonResponse(msg=str(e), status=status.HTTP_400_BAD_REQUEST)

    # 自定义action: 释放主机
    @action(detail=True, methods=["POST"])
    def release(self, request, pk=None, *args, **kwargs):
        try:
            released_host = HostManager.release_host(pk)
            # 记录操作审计日志
            _log_host_operation(request, released_host, "释放主机")
            return JsonResponse(
                msg=f"Host {released_host.name} has been successfully released.",
                status=status.HTTP_200_OK,
            )
        except ValueError as e:
            return JsonResponse(msg=str(e), status=status.HTTP_400_BAD_REQUEST)

    @action(detail=True, methods=["POST"])
    def check_connection(self, request, pk=None, *args, **kwargs):
        """检测主机连通性"""
        host = self.get_object()
        result = {
            "reachable": False,
            "ssh_ok": False,
            "error": None,
            "latency_ms": 0,
        }

        # TCP 端口探测
        start_time = time.time()
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock.settimeout(5)
            sock.connect((host.address, host.port or 22))
            sock.close()
            result["reachable"] = True
            result["latency_ms"] = int((time.time() - start_time) * 1000)
        except socket.timeout:
            result["error"] = "连接超时"
        except ConnectionRefusedError:
            result["error"] = "连接被拒绝"
        except OSError as e:
            result["error"] = str(e)

        if not result["reachable"]:
            return JsonResponse(data=result, msg="主机不可达")

        # SSH 认证验证
        try:
            connect_kwargs = {
                "host": host.address,
                "port": host.port or 22,
                "username": host.username,
                "known_hosts": None,
                "connect_timeout": 5,
            }
            if host.vtype == 0:
                connect_kwargs["password"] = host.get_password()
            else:
                pkey_str = host.pkey
                if pkey_str:
                    connect_kwargs["client_keys"] = [pkey_str]
                pkey_passwd = host.get_pkey_passwd()
                if pkey_passwd:
                    connect_kwargs["passphrase"] = pkey_passwd

            loop = asyncio.new_event_loop()
            try:
                conn = loop.run_until_complete(
                    asyncssh.connect(**connect_kwargs)
                )
                conn.close()
                result["ssh_ok"] = True
            finally:
                loop.close()
        except asyncssh.AuthenticationError as e:
            result["error"] = f"SSH 认证失败: {e}"
        except asyncssh.ConnectionRefusedError:
            result["error"] = "SSH 连接被拒绝"
        except Exception as e:
            result["error"] = f"SSH 连接异常: {e}"

        msg = "连通性检测通过" if result["ssh_ok"] else "SSH 连接异常"
        return JsonResponse(data=result, msg=msg)


def _log_host_operation(request, host, action):
    """记录主机操作审计日志"""
    from apps.sys.operlog.models import OperLog

    OperLog.objects.create(
        module="运维管理-主机管理",
        path=request.path,
        method=request.method,
        msg=f"{action}: {host.name}({host.address})",
        ip=request.META.get("REMOTE_ADDR", ""),
        creator_id=request.user.id if request.user.is_authenticated else None,
    )
