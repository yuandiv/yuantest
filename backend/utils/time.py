import time
import datetime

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