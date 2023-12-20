# -*- coding: utf-8 -*-
import re
import ast
import time
import logging
from io import StringIO
from datetime import datetime
from pathlib import Path
from typing import Any
from utils.terminal import Remote
from apps.oms.models import Device
from apps.tools.consumers import send_msg

logger = logging.getLogger(__name__)
logger.setLevel(logging.INFO)
handler = logging.StreamHandler()
formatter = logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
handler.setFormatter(formatter)
logger.addHandler(handler)
handler.stream = StringIO()


class Dut(Remote):
    def __init__(self, host, username, password, port=22, logger=None, send_logger_func=None) -> None:
        super().__init__(host, username, password, port, logger, send_logger_func)


def pcap2json(k: str, *args, **kwargs):
    """
    日志生成工具
    """
    result = []
    statistic = {'total': 0, 'pass': 0, 'fail': 0, 'block': 0}
    try:
        def send_logger_message():
            send_msg('pcap2json', args[0],
                     logger.handlers[0].stream.getvalue())
            logger.handlers[0].stream.seek(0)
            logger.handlers[0].stream.truncate()

        # 发包设备
        sdevice = Device.objects.filter(id=kwargs.get('sdevice')).first()
        sdut = Dut(host=sdevice.ip, username=sdevice.username,
                   password=sdevice.password, logger=logger, send_logger_func=send_logger_message)
        # 采集设备
        tdevice = Device.objects.filter(id=kwargs.get('tdevice')).first()
        tdut = Dut(host=tdevice.ip, username=tdevice.username,
                   password=tdevice.password, logger=logger, send_logger_func=send_logger_message)

        result.append(f'统计信息：{statistic}')
    except Exception as ex:
        result.append(f"发包程序异常：{ex}")
    finally:
        sdut.close()
        tdut.close()
    return '\n'.join(result)


if __name__ == '__main__':
    pcap2json()
