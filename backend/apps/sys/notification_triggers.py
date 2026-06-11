# -*- coding: utf-8 -*-

from .models import UserNotification


def create_notification(user, title, content, type="message", link="/system/notice", priority="normal"):
    """
    创建用户通知（会自动触发 post_save 信号 -> WebSocket 推送）

    :param user: 接收通知的用户对象
    :param title: 通知标题
    :param content: 通知内容
    :param type: 通知类型 system/message/warning/error
    :param link: 点击跳转链接
    :param priority: 优先级 normal/urgent
    """
    UserNotification.objects.create(
        user=user,
        title=title,
        content=content,
        type=type,
        link=link,
        priority=priority,
    )
