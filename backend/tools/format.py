import base64
from datetime import datetime
import socket
import struct
import time


def hex2oct(k:str):
    """十六进制转十进制"""
    return int(k,16)

def oct2hex(k:str):
    """十六进制转十进制"""
    return hex(int(k))

def int2ip(k:str|int):
    """十进制IP地址转点分格式IP地址"""
    k = int(k)
    if(k < 0):
        k = struct.unpack("I",struct.pack("i",k))[0]
    return socket.inet_ntoa(struct.pack("I",socket.htonl(k)))

def ip2int(k:str):
    """点分格式IP地址转十进制格式"""
    k = socket.inet_aton(k)
    return int(struct.unpack("!L",k)[0])

def str2hex(k:str):
    """字符串转十六进制字符串"""
    return k.encode().hex()

def hex2str(k:str):
    """十六进制字符串转字符串"""
    return base64.b16decode(k).decode()

def isipv6(k:str):
    """判断字符串是否为IPV6格式"""
    try:
        socket.inet_pton(socket.AF_INET6,k)
    except socket.error:
        return False
    return True

def format_datetime(k:str,format_ori="%Y-%m-%d %H:%M:%S (utc)",format_tar="%Y%m%d%H%M%Sz"):
    """转换时间格式"""
    return datetime.strftime(k,format_ori).__format__(format_tar)

def format_timestamp(k:str,format="%b %d, %Y %H:%M:%S.00000000 中国标准时间"):
    """标准时间转为时间戳"""
    return int(time.mktime(time.strptime(k,format)))

def format_localtime(k:str, format='%b %d, %Y:%M:%S'):
    """时间戳转标准时间"""
    return time.strftime(format,time.localtime(int(k)))

    