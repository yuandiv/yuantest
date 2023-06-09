# -*- coding: utf-8 -*-

import re
import ast
import hashlib
import random
import numpy as np
from .network import *
from .time import *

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
            k = ip2int(k)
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
    后置格式化处理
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
