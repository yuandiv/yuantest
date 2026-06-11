# -*- coding: utf-8 -*-

import json
import logging
import time
import httpx
from datetime import datetime, timedelta
from django.core.cache import cache

logger = logging.getLogger(__name__)

# 告警静默期（秒），同一任务同一主机在此期间不重复告警
ALERT_SILENCE_PERIOD = 600  # 10 分钟


def _get_silence_key(job_id, host_address):
    """生成告警静默缓存 key"""
    return f"hawkeye_alert_silence:{job_id}:{host_address}"


def is_alert_silenced(job_id, host_address):
    """检查是否在静默期内"""
    key = _get_silence_key(job_id, host_address)
    return cache.get(key) is not None


def set_alert_silence(job_id, host_address):
    """设置告警静默"""
    key = _get_silence_key(job_id, host_address)
    cache.set(key, True, ALERT_SILENCE_PERIOD)


def send_alert(job, host, message, title=None):
    """
    发送鹰眼告警通知

    Args:
        job: HawkeyeJob 实例
        host: Host 实例
        message: 告警消息内容
        title: 告警标题
    """
    if not job.alert_config:
        return

    # 检查静默期
    if is_alert_silenced(str(job.id), host.address):
        logger.info(f"告警静默中，跳过: job={job.name}, host={host.address}")
        return

    config = job.alert_config
    channels = config.get("channels", [])
    alert_title = title or f"鹰眼监控告警 - {job.name}"

    alert_content = (
        f"**任务**: {job.name}\n"
        f"**主机**: {host.address} ({host.name})\n"
        f"**时间**: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n"
        f"**内容**: {message[:500]}"
    )

    for channel in channels:
        try:
            if channel == "dingtalk":
                _send_dingtalk(config.get("webhook_url"), alert_title, alert_content)
            elif channel == "wecom":
                _send_wecom(config.get("webhook_url"), alert_title, alert_content)
            elif channel == "email":
                _send_email(config.get("recipients", []), alert_title, alert_content)
        except Exception as e:
            logger.error(f"告警发送失败: channel={channel}, error={e}")

    # 设置静默
    set_alert_silence(str(job.id), host.address)


def _send_dingtalk(webhook_url, title, content):
    """发送钉钉 Webhook 告警"""
    if not webhook_url:
        logger.warning("钉钉 Webhook URL 未配置")
        return

    payload = {
        "msgtype": "markdown",
        "markdown": {
            "title": title,
            "text": f"### {title}\n\n{content}",
        },
    }
    with httpx.Client(timeout=10) as client:
        resp = client.post(webhook_url, json=payload)
        if resp.status_code != 200 or resp.json().get("errcode") != 0:
            logger.error(f"钉钉告警发送失败: {resp.text}")


def _send_wecom(webhook_url, title, content):
    """发送企业微信 Webhook 告警"""
    if not webhook_url:
        logger.warning("企业微信 Webhook URL 未配置")
        return

    payload = {
        "msgtype": "markdown",
        "markdown": {
            "content": f"### {title}\n\n{content}",
        },
    }
    with httpx.Client(timeout=10) as client:
        resp = client.post(webhook_url, json=payload)
        if resp.status_code != 200 or resp.json().get("errcode") != 0:
            logger.error(f"企业微信告警发送失败: {resp.text}")


def _send_email(recipients, title, content):
    """发送邮件告警"""
    if not recipients:
        logger.warning("邮件告警收件人未配置")
        return

    from django.core.mail import send_mail

    try:
        send_mail(
            subject=title,
            message=content,
            from_email=None,
            recipient_list=recipients,
            fail_silently=False,
        )
    except Exception as e:
        logger.error(f"邮件告警发送失败: {e}")
