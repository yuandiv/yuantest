# -*- coding: utf-8 -*-

import re
import time
import base64
import socket
import struct
import datetime
import ipaddress
import numpy as np
from binascii import *


def is_ipv4(k: str):
    """
    判断字符串是否为IPv4地址
    """
    try:
        socket.inet_pton(socket.AF_INET, k)
    except socket.error:
        return False
    return True


def is_ipv6(k: str):
    """
    判断字符串是否为IPv6地址
    """
    try:
        socket.inet_pton(socket.AF_INET6, k)
    except socket.error:
        return False
    return True


def ipv42int(k: str):
    """
    点分格式IPv4地址转十进制格式
    """
    if (isinstance(k, str)):
        k = socket.inet_aton(k)
        k = int(struct.unpack("!L", k)[0])
    return k


def int2ipv4(k: str | int):
    """
    十进制IP地址转点分格式IP地址
    """
    k = int(k)
    if (k < 0):
        k = struct.unpack("I", struct.pack("i", k))[0]
    return socket.inet_ntoa(struct.pack("I", socket.htonl(k)))


def ipv62int(k: str):
    """
    IPv6地址转十进制格式
    """
    k = socket.inet_pton(socket.AF_INET6, k)
    return int.from_bytes(k, byteorder='big')


def hexstr2oct(k: str, is_fhex=True):
    """
    带有0x的十六进制字符串转十进制
    """
    if (isinstance(k, str)):
        if (k.startswith('0x')):
            if (is_fhex):
                k = int(k, 16)
    return k


def oct2hex(k: str):
    """十六进制转十进制"""
    if (isinstance(k, str)):
        k = hex(int(k))
    return k


def str2hex(k: str):
    """字符串转十六进制字符串"""
    if (isinstance(k, str)):
        k = k.encode().hex()
    return k


def hex2str(k: str):
    """十六进制字符串转字符串"""
    if (isinstance(k, str)):
        k = base64.b16decode(k).decode()
    return k


def time2int(k: str):
    if (isinstance(k, str)):
        time_formats = [
            '%a, %d %b %Y %H:%M:%S %z (CST)',
            '%a, %d %b %Y %H:%M:%S GMT',
            '%Y-%m-%d %H:%M:%S (UTC)',
            '(0)%b %d, %Y %H:%M:%S.000000000 UTC',
            '(0)%b %d, %Y %H:%M:%S.000000000 %Z',
            '%b %d, %Y %H:%M:%S.000000000 %Z',
            '%a, %d %b, %Y %H:%M:%S %z',
            '%Y-%m-%d %H:%M:%S'
        ]
        for tf in time_formats:
            try:
                return int(time.mktime(time.strptime(k, tf)))
            except OverflowError:  # 1970 8:00 之前的事件转换时会抛出OverflowError异常
                return 0
            except:
                continue
    return k


def science2int(k: str):
    """
    将科学计数字符串转为整型
    :param k:字符串
    :return: 整型值
    """
    if (isinstance(k, str)):
        if (re.match(r'^\d+\.\d+e\+\d+$', k, re.I)):
            k = int(float(k))
    return k


def timeA_to_timeB(k: str, format_A='(0)%b %d, %Y %H:%M:%S.000000000 %Z', format_B='%Y-%m-%d %H:%M:%S'):
    """
    将A格式时间，转为B格式时间
    """
    return time.strftime(format_B, time.strftime(format_A, k))


def datetimeA_to_datetimeB(k: str, datetime_A='%Y-%m-%d %H:%M:%S (utc)', datetime_B='%Y%m%d%H%M%Sz'):
    """
    将A格式时间，转为B格式时间
    """
    return datetime.datetime.strptime(k, datetime_A).__format__(datetime_B)


def format_ipv6(k: str):
    """格式化IPv6地址"""
    if (is_ipv6(k)):
        k = ipaddress.IPv6Address(k)
    return k
