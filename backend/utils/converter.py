# -*- coding: utf-8 -*-

import re
import ast
import time
import random
import base64
import socket
import struct
import hashlib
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


CHAR_SET = ("2", "3", "4", "5",
            "6", "7", "8", "9", "A", "B", "C", "D", "E", "F", "G", "H",
            "J", "K", "L", "M", "N", "P", "Q", "R", "S", "T", "U", "V",
            "W", "X", "Y", "Z")

def literal_eval(k:str):
    """
    将字符串转换为Python对象
    """
    try:
        return ast.literal_eval(k)
    except Exception as e:
        return (k)

def list_str2int(k:list):
    """
    将列表中的字符串型数值，转换为整型数值
    """
    return list(map(lambda x:list(map(int,x.split(','))),k))[0]

def random_str(number=16):
    """
    返回特定长度的随机字符串(非进制)
    :return:
    """
    result = ""
    for i in range(0, number):
        inx = random.randint(0, len(CHAR_SET) - 1)
        result += CHAR_SET[inx]
    return result


def has_md5(k:str, salt='123456'):
    """
    md5 加密
    :param k:
    :param salt:
    :return:
    """
    # satl是盐值，默认是123456
    k = k + salt
    md = hashlib.md5()  # 构造一个md5对象
    md.update(k.encode())
    res = md.hexdigest()
    return res

def format_scientific(k:str):
    """
    将科学计数字符串转为整型
    :param k:字符串
    :return: 整型值
    """
    if(isinstance(k,str)):
        if(re.match(r'^\d+\.\d+e\+\d+$',k,re.I)):
            k = int(float(k))
    return k

def format_digit(k:str, is_fhex=True):
    """
    格式化数值型值
    """
    if(isinstance(k,list)):
        k = list(map(lambda x: format_digit(x,is_fhex)))
    elif(isinstance(k,str)):
        if(k.strip(' ').isdigit()):
            k = int(k)
        elif(re.match(r'^\w+:\w+:\w+:\w+:\w+:\w+:$',k)):
            k = int(k.replace(':',''),16)
        elif(is_ipv4(k)):
            k = ipv42int(k)
        elif(is_ipv6(k)):
            k= ipv62int(k)
        k = hexstr2oct(k,is_fhex)
    return k

def format_float(k):
    """
    将浮点型数值转换为整型数值
    """
    if(isinstance(k,list)):
        k = list(map(lambda x: format_digit(x),k))
    if(isinstance(k,str)):
        k = float(k) if '.' in k else int(k)
    return k

def format_float64(k:np.float64):
    """
    格式化 float64 类型
    """
    if(isinstance(k,np.float64)):
        if k == 0:
            k = int(k)
        d = np.fmod(k,int(k))
        if(not np.isnan(d)):
            if(d==0):
                k = int(k)
    return k

def format_str(k:str,is_split=True,is_fhex=True, is_int=True,is_timestamp=False,is_float=False):
    """
    处理任意字符串类型
    """
    if(isinstance(k,str)):
        k = k.strip(' ')
        if(',' in k):
            k = [str(hexstr2oct(x,is_fhex)) for x in k.split(',')]
            if(not is_split):
                k = ','.join(k)
        k = format_scientific(k)
        k = format_digit(k) if(is_int) else k
        k = format_float(k) if(is_float) else k
        k = time2int(k) if(is_timestamp) else k

def format_value(k:str,is_split=True,is_fhex=True, is_int=True,is_timestamp=False,is_float=False):
    """
    还原格式化处理
    :param k:
    :param is_split:
    :param is_fhex:
    :param is_lower:
    :param is_upper:
    :param is_int:
    :param is_timestamp:
    :param is_float:
    :return:
    """
    if(isinstance(k,list)):
        k = list(map(lambda x: format_value(x,is_split,is_fhex,is_int,is_timestamp,is_float),k))
    else:
        k = format_float64(k)
        k = format_str(k,is_split,is_fhex,is_int,is_timestamp,is_float)
    return k


def timestamp_to_localtime(k:str,format='%b %d, %Y %H:%M:%S'):
    """
    将本地标准时间按照format格式转换
    """
    return time.strftime(format,time.localtime(int(k)))

def timeA_to_timeB(k:str,format_A='(0)%b %d, %Y %H:%M:%S.000000000 %Z',format_B='%Y-%m-%d %H:%M:%S'):
    """
    将A格式时间，转为B格式时间
    """
    return time.strftime(format_B,time.strftime(format_A,k))

def datetimeA_to_datetimeB(k:str,datetime_A='%Y-%m-%d %H:%M:%S (utc)',datetime_B='%Y%m%d%H%M%Sz'):
    """
    将A格式时间，转为B格式时间
    """
    return datetime.datetime.strptime(k,datetime_A).__format__(datetime_B)

def time2int(k:str):
    if(isinstance(k,str)):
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
                return int(time.mktime(time.strptime(k,tf)))
            except OverflowError: # 1970 8:00 之前的事件转换时会抛出OverflowError异常
                return 0
            except:
                continue
    return k