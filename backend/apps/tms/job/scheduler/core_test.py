# -*- coding: utf-8 -*-

import time,re
from inspect import isfunction, getmembers
from datetime import datetime
from pathlib import Path
from utils.shell import SSH
from deepdiff import DeepDiff
import json
import pandas as pd
import traceback

TEST_PARAMS={
    "test_mode":"jx",
    "input":{
        "network":"",
        "speed":"",
    },
    "output":{
        "output_path":"",
        "backup":False,
        "backup_path":"",
    },
    "checking":{
        "resources":"", 
        "ignore_string_case":True,
        "ignore_order":True,
        "report_repetition":True
    }
}

JOB_OR_CASE_STATUS={
    "norun":"0",
    "init":"1",
    "running":"2",
    "success":"3",
    "failed":"4",
    "block":"5",
    "paused":"6",
    "stopped":"7",
}

STEP_RESULT={
    "success":"0",
    "failed":"1",
    "block":"2",
    "ignore":"3",
}




class CoreTest():
    def __init__(self, instance) -> None:
        self.instance = instance,
        self.params = instance.params
        # 输入设备：存放Pcap数据包，主目录为/home/TestTask/
        self.sr=SSH(host=instance.input.host,username=instance.input.username,password=instance.input.password)
        # 输出设备：存放被测件输出资源，主要包括元数据、通联元数据、业务报文等
        self.sc=SSH(host=instance.output.host,username=instance.output.username,password=instance.output.password)
        # 是否备份  "backup":{}
        self.backup = instance.backup
        # 原输出目录
        self.output_path = instance.output_path
        # 目标备份目录
        self.backup_path = instance.backup_path
        # 资源文件路径
        self.resources = instance.resource
        # 网卡地址
        self.network = instance.network
        # 发包速率、
        self.speed = instance.speed

    def handle_expect(expect):
        return expect
    
    def handle_actual(actual):
        return actual

    def basic_test(self,step,timeout=30, times=1000):
        count = 0
        current_size = ""

        # 先清理历史输出信息
        self.sc.rm(self.output_path)

        # 上传样本规则
        self.sr.cp()

        # 回放样本数据
        self.sr.send_pcap(network=self.network,speed=self.speed,pcap=step.pcap)

        # 等待被测件处理完成
        if(self.backup):
            while count<times:
                count = count +1
                time.sleep(timeout)
                size = self.sc.dusb()
                if(current_size==size):
                    break
                else:
                    current_size=size
            self.sc.cp(self.output_path,self.backup_path)

    def basic_match(self,case=None,step=None):
        deep_diff = self.params.get("deep_diff")
        state = JOB_OR_CASE_STATUS["runing"]

        try:
            expect = self.handle_expect(step.expect)
            actual = self.handle_actual()
            step["actual"] = actual
            if diff:=DeepDiff(expect,actual,**deep_diff):
                case["detail"] = case["detail"] + str(diff)
                step["result"] = STEP_RESULT["failed"]
            else:
                case["result"]= STEP_RESULT["success"]
        except:
            step["result"]=STEP_RESULT["block"]
            case["detail"]=case["detail"] + traceback.format_exc()
        
        case[""]
            
    def main(self,case):
        # 测试模式，默认为pbp。pbp表示逐包测试，mix表示混杂测试，link表示
        """
        1、清空网盘
        2、上传样本规则
        3、回放样本数据
        4、比对内容
        """
        stuff = datetime.strftime(datetime.now(),"%Y%m%d%H%M%S")
        backup_path = Path(self.backup_path).joinpath("%s_%s"%(case.number,stuff)).as_posix()
        for step in case.steps:
            self.basic_test(case,step)
            self.basic_match(case,step)
        return self.case
