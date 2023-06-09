import base64
import socket
import struct
import ipaddress
from binascii import *
from datetime import datetime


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

def ip2int(k: str):
    """
    点分格式IPv4地址转十进制格式
    """
    if (isinstance(k, str)):
        k = socket.inet_aton(k)
        k = int(struct.unpack("!L", k)[0])
    return k

def int2ip(k: str | int):
    """
    十进制IP地址转点分格式IP地址
    """
    k = int(k)
    if (k < 0):
        k = struct.unpack("I", struct.pack("i", k))[0]
    return socket.inet_ntoa(struct.pack("I", socket.htonl(k)))

def ipv62int(k:str):
    """
    IPv6地址转十进制格式
    """
    k = socket.inet_pton(socket.AF_INET6,k)
    return int.from_bytes(k,byteorder='big')

def format_ipv6(k: str):
    """格式化IPv6地址"""
    if (is_ipv6(k)):
        k = ipaddress.IPv6Address(k)
    return k

def hexstr2oct(k: str, is_fhex=True):
    """
    带有0x的十六进制字符串转十进制
    """
    if(isinstance(k,str)):
        if ( k.startswith('0x')):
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

