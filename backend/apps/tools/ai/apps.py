# -*- coding: utf-8 -*-
import atexit
import logging
from django.apps import AppConfig

logger = logging.getLogger(__name__)


class AiConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'apps.tools.ai'
    verbose_name = 'AI助手'

    def ready(self):
        """应用启动时注册 httpx 客户端清理钩子"""
        try:
            from .llm_service import LLMService

            def _cleanup_httpx_client():
                """进程退出时尝试关闭 httpx 客户端"""
                if LLMService._client is not None and not LLMService._client.is_closed:
                    try:
                        import asyncio
                        loop = asyncio.get_event_loop()
                        if loop.is_running():
                            # 事件循环仍在运行，创建 task 关闭
                            loop.create_task(LLMService.close_client())
                        else:
                            # 事件循环已停止，同步关闭
                            loop.run_until_complete(LLMService.close_client())
                    except Exception:
                        pass

            atexit.register(_cleanup_httpx_client)
        except Exception as e:
            logger.warning(f"AI 模块 httpx 清理钩子注册失败: {e}")
