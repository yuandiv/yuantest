import base64
import socket
import struct
import ipaddress
from binascii import *
from datetime import datetime


def list2tree(data: list, index: int = None) -> list:
    """列表转树函数-非递归方法"""
    mapping: dict = dict(zip([i['id'] for i in data], data))
    container: list = []
    for d in data:
        parent: dict = mapping.get(str(d['parent']))
        if parent == index:
            container.append(d)
        else:
            children: list = parent.get('children')
            if not children:
                children = []
            children.append(d)
            parent.update({'children': children})
    return container


def list_to_tree(data: list, index: int = None):
    """列表转树函数-递归方法"""
    container: list = []
    for x in data:
        if (str(x['parent']) == index):
            x['children'] = list_to_tree(x['id'], data)
            container.append(x)
    return container


def hex0x2oct(k: str, fhex=True):
    """带有0x的十六进制字符串转十进制"""
    if (isinstance(k, str)):
        if (k.startswith('0x')):
            if (fhex):
                k = int(k, 16)
    return k


def oct2hex(k: str):
    """十六进制转十进制"""
    if (isinstance(k, str)):
        k = hex(int(k))
    return k


def int2ip(k: str | int):
    """十进制IP地址转点分格式IP地址"""
    k = int(k)
    if (k < 0):
        k = struct.unpack("I", struct.pack("i", k))[0]
    return socket.inet_ntoa(struct.pack("I", socket.htonl(k)))


def ip2int(k: str):
    """点分格式IP地址转十进制格式"""
    if (isinstance(k, str)):
        k = socket.inet_aton(k)
        k = int(struct.unpack("!L", k)[0])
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


def format_ipv6(k: str):
    """格式化IPv6地址"""

    def is_ipv6(k: str):
        """判断字符串是否为IPv6地址"""
        try:
            if (isinstance(k, str)):
                socket.inet_pton(socket.AF_INET6, k)
        except socket.error:
            return False
        return True

    if (is_ipv6(k)):
        k = ipaddress.IPv6Address(k)
    return k


def datetime_formatter(k: str, format_ori="%Y-%m-%d %H:%M:%S (utc)", format_tar="%Y%m%d%H%M%Sz"):
    """转换时间格式"""
    if (isinstance(k, str)):
        k = datetime.strftime(k, format_ori).__format__(format_tar)
    return k
