import base64
import socket
import struct
import time
import json
import re
import ipaddress
import netaddr
from binascii import *
import pandas as pd
import numpy as np  
from datetime import datetime


def hex0x2oct(k:str,fhex=True):
    """带有0x的十六进制字符串转十进制"""
    if(isinstance(k,str)):
        if(k.startswith('0x')):
            if(fhex):
                k = int(k,16)
    return k

def oct2hex(k:str):
    """十六进制转十进制"""
    if(isinstance(k,str)):
        k = hex(int(k))
    return k

def int2ip(k:str|int):
    """十进制IP地址转点分格式IP地址"""
    k = int(k)
    if(k < 0):
        k = struct.unpack("I",struct.pack("i",k))[0]
    return socket.inet_ntoa(struct.pack("I",socket.htonl(k)))

def ip2int(k:str):
    """点分格式IP地址转十进制格式"""
    if(isinstance(k,str)):
        k = socket.inet_aton(k)
        k = int(struct.unpack("!L",k)[0])
    return k

def str2hex(k:str):
    """字符串转十六进制字符串"""
    if(isinstance(k,str)):
        k = k.encode().hex()
    return k

def hex2str(k:str):
    """十六进制字符串转字符串"""
    if(isinstance(k,str)):
        k = base64.b16decode(k).decode()
    return k

def isipv6(k:str):
    """判断字符串是否为IPV6格式"""
    try:
        if(isinstance(k,str)):
            socket.inet_pton(socket.AF_INET6,k)
    except socket.error:
        return False
    return True

def format_datetime(k:str,format_ori="%Y-%m-%d %H:%M:%S (utc)",format_tar="%Y%m%d%H%M%Sz"):
    """转换时间格式"""
    if(isinstance(k,str)):
        k = datetime.strftime(k,format_ori).__format__(format_tar)
    return k

def format_timestamp(k:str,format="%b %d, %Y %H:%M:%S.00000000 中国标准时间"):
    """标准时间转为时间戳"""
    if(isinstance(k,str)):
        k = int(time.mktime(time.strptime(k,format)))
    return k

def format_localtime(k:str, format='%b %d, %Y:%M:%S'):
    """时间戳转标准时间"""
    if(isinstance(k,str)):
        k = time.strftime(format,time.localtime(int(k)))
    return k

def format_ascii(k:str):
    """格式化处理ascii字符"""
    strs = ['\x00','\x01','\x02','\x03','\x1b','\x14','\x0f','\u202c']
    if(isinstance(k,str)):
        for item in strs:
            k = k.replace(item,'')
        k = re.compile(r'\\(?![/u]")').sub(r"\\\\",k)
        k = k.replace("\\u0000",'').replace("u'","'").replace("\'",'"').replace("\\",r"\\").replace('\\"','')
    return k

def is_ipv6(k:str):
    """判断字符串是否为IPv6地址"""
    try:
        if(isinstance(k,str)):
            socket.inet_pton(socket.AF_INET6,k)
    except socket.error:
        return False
    return True

def is_mac(k:str):
    """判断字符串是否为MAC地址"""
    if(isinstance(k,str)):
        if(re.match(r'^\w+:\w+:\w+:\w+:\w+:\w+$'),k):
            return True
    return False

def format_mac(k:str):
    """格式化MAC地址"""
    if(is_mac):
        k = k.replace(':','')
    return k

def format_ipv6(k:str):
    """格式化IPv6地址"""
    if(is_ipv6(k)):
        k = ipaddress.IPv6Address(k)
    return k

def format_scientific(k:str):
    """将科学计数字符串转换为整型"""
    if(isinstance(k,str)):
        if(re.match(r'^\d+\.\d+e\+\d+$',k,re.I)):
            k = int(float(k))
    return k

def format_str(k:str, fhex = True, upper=False,isint=False, lower=False):
    """对某类型字符串格式化"""
    if(isinstance(k,np.float64)):
        if(k==0):
            k = int(k)
        d = np.fmod(k,int(k))
        if(not np.isnan(d)):
            if(d==0):
                k = int(k)
    else:
        k = k.strip()
        k = format_ascii(k) # 自动处理ASCII码异常
        k = int(k) if(isint) else k  # 自动处理int类型值
        k = hex0x2oct(k,fhex) # 自动处理16进制类型值  
        k = format_ipv6(k) # 自动转换IPv6地址
        k = format_scientific(k) # 自动转换科学计数法
        k = k.lower() if(lower) else k # 自动转换为小写
        k = k.upper() if(upper) else k # 自动转换为大写
    return k
