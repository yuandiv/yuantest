# -*- coding: utf-8 -*-

import json
import time
import traceback
import pandas as pd
from datetime import datetime
from pathlib import Path
from utils.terminal import Remote
from deepdiff import DeepDiff
from jsonpath import jsonpath
from utils.converter import *
from utils.jsonsearch import JsonSearch

STATUS={
    "norun":"0",
    "init":"1",
    "running":"2",
    "success":"3",
    "failed":"4",
    "block":"5",
    "paused":"6",
    "stopped":"7",
}

class Status:
    NORUN = '0' # 未执行
    INIT = '1' # 初始化
    RUNNIG = '2' # 执行中
    SUCCESS ='3' # 执行成功
    FAILED = '4' # 执行失败
    BLOCK = '5' # 执行阻塞
    PAUSED = '6' # 暂停执行
    STOPPED = '7' # 停止执行

class Result:
    SUCCESS = '0' # 结果成功
    FAILED = '1' # 结果失败
    BLOCK = '2' # 结果阻塞
    IGNORE = '3' # 结果忽略

class CoreTest():
    def __init__(self, instance) -> None:
        self.prescript = instance.prescript
        self.postscript = instance.postscript
        self.params = json.loads(instance.params)
         # 输入设备：存放Pcap数据包，主目录为/home/TestTask/
        self.sr=Remote(**jsonpath(self.params,'$..dut')[0])
        # 输出设备：存放被测件输出资源，主要包括元数据、通联元数据、业务报文等
        self.sc=Remote(**jsonpath(self.params,'$..dut')[1])
        # 资源文件路径
        self.resources = jsonpath(self.params,'$..resources')[0]
        # JSON资源读取方式
        self.read_json_mode = 'content'
        # 任务日志信息
        self.JOBLOG = ''
        # 用例日志信息
        self.CASELOG = ''

    def get_actual(self,step):
        try:
            step['detail'] = ''
            step['actual'] = []
            pcap = step.get('pcap')
            binding = step.get('binding')
            if(pcap):
                if(binding):
                    field = binding[0]['name']
                    step['detail'] = step['detail'] + "绑定信息：%s\n"%(field)
                    folder_path = Path(self.resources).joinpath(Path(pcap).parent.stem,Path(pcap).stem).as_posix()
                    content = self.sc.read_json_folder(folder_path)
                    json_data = JsonSearch(content)
                    step['actual'] = str(json_data.serach_all_value(field))
                else:
                    step['detail'] = step['detail'] + "绑定信息：%s\n"%('空')
            else:
                step['detail'] = step['detail'] + "样本数据：%s\n"%('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{ex}')
        return step

    def step_exec(self, case, step, timeout=30, times=1000):
        count = 0
        total = 0
        # 当前时间戳
        stuff = datetime.strftime(datetime.now(),"%Y%m%d%H%M%S")
        # 网卡地址
        network = jsonpath(self.params,'$..network')[0]
        # 发包速率
        speed = jsonpath(self.params,'$..speed')[0]
        # 输出目录
        output_path = jsonpath(self.params,'$..output_path')[0]
        # 备份目录，备份目录默认关闭，设置备份目录后则开启备份功能
        backup_path = jsonpath(self.params,'$..backup_path')[0]
        # 单个用例或步骤的数据备份目录为：
        backup_path = Path(backup_path).joinpath("%s_%s"%(case.number,stuff)).as_posix() if backup_path else None
        # 规则上传方式：txt/rule/xml/sql/api
        rule_update = jsonpath(self.params,'$..rule_update')[0]
        # 规则上传路径
        rule_path = jsonpath(self.params,'$..rule_path')[0]

        # 先清理历史输出信息
        self.sc.rm(output_path)

        # 上传样本规则
        if(rule_update in 'api'):
            pass
        else:
            self.sr.cp(step['rule'],rule_path)

        # 回放样本数据
        self.sr.send_pcap(network=network,speed=speed,pcap=step['pcap'])

        # 等待被测件处理完成
        if(Path(backup_path).exists()):
            while count<times:
                count = count +1
                time.sleep(timeout)
                size = self.sc.dusb()
                if(total==size):
                    break
                else:
                    total=size
            self.sc.cp(self.output_path,self.backup_path)

    def step_match(self, step=None):
        compare = jsonpath(self.params,'$..compare')[0]
        if(step.get('exp')):
            try:
                step = self.get_actual(step)
                if diff:=DeepDiff(literal_eval(step.get('exp')), literal_eval(step.get('actual')), **compare):
                    diff_str = str(diff).replace('old_','期望值：').replace('new_','实际值：').replace('iterable_item_removed','实际值缺失：').replace('iterable_item_added','实际值新增：')
                    step['detail'] = diff_str
                    step['result'] = Result.FAILED
                else:
                    step['result'] = Result.SUCCESS
            except:
                step["result"]= Result.BLOCK
                self.CASELOG = self.CASELOG + traceback.format_exc()
        return step
            
    def run_step(self,step):
        """
        1、清空网盘
        2、上传样本规则
        3、回放样本数据
        4、比对内容
        """
        return self.step_match(step)
    
    def run_script(self,script):
        if(script):
            exec(script)
