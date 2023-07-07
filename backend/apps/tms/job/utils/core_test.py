# -*- coding: utf-8 -*-

import json
import time
import traceback
import pandas as pd
from datetime import datetime
from pathlib import Path
from utils.terminal import Remote
from jsonpath import jsonpath
from utils.converter import *
from utils.jsonsearch import JsonSearch
from .core_diff import CoreDiff

STATUS = {
    "norun": "0",
    "init": "1",
    "running": "2",
    "success": "3",
    "failed": "4",
    "block": "5",
    "paused": "6",
    "stopped": "7",
}


class Status:
    NORUN = '0'  # 未执行
    INIT = '1'  # 初始化
    RUNNING = '2'  # 执行中
    SUCCESS = '3'  # 执行成功
    FAILED = '4'  # 执行失败
    BLOCK = '5'  # 执行阻塞
    PAUSED = '6'  # 暂停执行
    STOPPED = '7'  # 停止执行


class Result:
    SUCCESS = '0'  # 结果成功
    FAILED = '1'  # 结果失败
    BLOCK = '2'  # 结果阻塞
    IGNORE = '3'  # 结果忽略


class CoreTest():
    def __init__(self, instance) -> None:
        self.group = instance.group
        self.prescript = instance.prescript
        self.postscript = instance.postscript
        self.params = json.loads(instance.params)
        
        # 任务执行日志详细信息
        self.jldetail = ''
        # 用例执行日志详细信息
        self.tldetail = ''

    def _step_exec(self, step=None, handle_step_func=None):
        compare = jsonpath(self.params, '$..compare')[0]
        if (step.get('exp')):
            try:
                step = handle_step_func(step) if (
                    handle_step_func) else self._handle_step_default(step)
                diff = CoreDiff(literal_eval(step.get('exp')),
                                literal_eval(step.get('actual')), **compare)
                step['result'] = Result.SUCCESS if diff.compare() else Result.FAILED
                step['detail'] = step['detail'] + str(diff)
            except:
                step["result"] = Result.BLOCK
                self.tldetail = self.tldetail + traceback.format_exc()
        return step

    def _handle_step_default(self, step):
        try:
            step['detail'] = ''
            step['actual'] = []
        except Exception as ex:
            raise Exception(f'实际值提取异常：{ex}')
        return step

    def _handle_step_jx(self, step):
        try:
            step['detail'] = ''
            step['actual'] = []
            pcap = step.get('pcap')
            binding = step.get('binding')
            dut = Remote(**jsonpath(self.params, '$..dut')[0])
            # 资源文件路径
            resources = jsonpath(self.params, '$..resources')[0]
            if (pcap):
                if (binding):
                    field = binding[0]['name']
                    folder_path = Path(resources).joinpath(
                        Path(pcap).parent.stem, Path(pcap).stem).as_posix()
                    content = dut.read_json_folder(
                        folder_path)
                    json_data = JsonSearch(content)
                    step['actual'] = str(json_data.serach_all_value(field))
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % (field)
                else:
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{ex}')
        return step

    def _handle_step_hy(self, step):
        try:
            step['detail'] = ''
            step['actual'] = []
            pcap = step.get('pcap')
            binding = step.get('binding')
            dut = Remote(**jsonpath(self.params, '$..dut')[0])
            # 资源文件路径
            resources = jsonpath(self.params, '$..resources')[0]
            if (pcap):
                if (binding):
                    field = binding[0]['name']
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % (field)
                    folder_path = Path(resources).joinpath(
                        Path(pcap).parent.stem, Path(pcap).stem).as_posix()
                    content = dut.read_json_folder(folder_path)
                    json_data = JsonSearch(content)
                    step['actual'] = str(json_data.serach_all_value(field))
                else:
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{ex}')
        return step

    def _handle_step_sx(self, step):
        """
            筛选测试：
            1、上传规则
            2、发送数据包
            3、等待数据处理完成
            4、获取命中及包数
        """
        try:
            step['detail'] = ''
            step['actual'] = []
            rule = step.get('rule')
            pcap = step.get('pcap')
            mode = jsonpath(self.params, '$..mode')[0]
            dut = Remote(
                **jsonpath(self.params, '$..dut')[0])
            update_rule_script = jsonpath(
                self.params, '$..update_rule_script')[0]
            send_data_script = jsonpath(self.params, '$..send_data_script')[0]
            count_hits_script = jsonpath(
                self.params, '$..count_hits_script')[0]
            count_hit_packets_script = jsonpath(
                self.params, '$..count_hit_packets_script')[0]

            if (rule):
                # 1）上传规则
                dut.cmd(
                    f'python3 {Path(update_rule_script)} -r {rule}')

                if (pcap):
                    # 2）发送数据包
                    dut.cmd(
                        f'python3 {Path(send_data_script)} -m {mode} -p {pcap}')

                    # 4）获取命中及包数
                    count_hit = dut.cmd(
                        f'python3 {Path(count_hits_script)}')
                    count_hit_packets = dut.cmd(
                        f'python3 {Path(count_hit_packets_script)}')
                    step['actual'] = [count_hit, count_hit_packets]
                else:
                    step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本规则：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{ex}')
        return step

    def _handle_step_tl(self, step):
        """
            通联测试：
            1、上传规则
            2、发送数据包
            3、等待数据处理完成
            4、获取通联
        """
        try:
            step['detail'] = ''
            step['actual'] = []
            rule = step.get('rule')
            pcap = step.get('pcap')
            binding = step.get('binding')
            mode = jsonpath(self.params, '$..mode')[0]
            dut = Remote(**jsonpath(self.params, '$..dut')[0])
            update_rule_script = jsonpath(
                self.params, '$..update_rule_script')[0]
            send_data_script = jsonpath(self.params, '$..send_data_script')[0]
            # 资源文件路径
            resources = jsonpath(self.params, '$..resources')[0]
            if (rule):
                # 1）上传规则
                dut.cmd(
                    f'python3 {Path(update_rule_script)} -r {rule}')
                if (pcap):
                    # 2）发送数据包
                    dut.cmd(
                        f'python3 {Path(send_data_script)} -m {mode} -p {pcap}')

                    if (binding):
                        # 3）获取通联
                        field = binding[0]['name']
                        folder_path = Path(resources).joinpath(
                            Path(rule).parent.stem, Path(rule).stem).as_posix()
                        content = dut.read_json_folder(
                            folder_path)
                        json_data = JsonSearch(content, mode='')
                        step['actual'] = str(json_data.serach_all_value(field))
                        step['detail'] = step['detail'] + "绑定信息：%s\n" % (field)
                    else:
                        step['detail'] = step['detail'] + "绑定信息：%s\n" % ('空')
                else:
                    step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本规则：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{ex}')
        return step

    def run_prescript(self):
        return exec(self.prescript) if (self.prescript) else None

    def run_step(self, step):
        if (self.group == '3'):
            return self._step_exec(step, handle_step_func=self._handle_step_jx)
        elif (self.group == '4'):
            return self._step_exec(step, handle_step_func=self._handle_step_hy)
        elif (self.group == '5'):
            return self._step_exec(step, handle_step_func=self._handle_step_sx)
        elif (self.group == '6'):
            return self._step_exec(step, handle_step_func=self._handle_step_tl)
        else:
            return step

    def run_postscript(self):
        return exec(self.postscript) if (self.postscript) else None
