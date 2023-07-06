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
        # 资源文件路径
        self.resources = jsonpath(self.params, '$..resources')[0]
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

    def _handle_timesleep(self, ssh: Remote):
        count = 0
        total = 0
        check_path = jsonpath(self.params, '$..check_path')[
            0] if jsonpath(self.params, '$..check_path') else ''
        timeout = jsonpath(self.params, '$..timeout')[
            0] if jsonpath(self.params, '$..timeout') else 30
        times = jsonpath(self.params, '$..times')[0] if jsonpath(
            self.params, '$..times') else 1000

        if (Path(check_path).exists()):
            while count < times:
                count = count+1
                time.sleep(timeout)
                size = ssh.dusb()
                if (total == size):
                    break
                else:
                    total = size
        else:
            raise FileNotFoundError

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
            local_storage_device = Remote(
                **jsonpath(self.params, '$..local_storage_device')[0])
            if (pcap):
                if (binding):
                    field = binding[0]['name']
                    folder_path = Path(self.resources).joinpath(
                        Path(pcap).parent.stem, Path(pcap).stem).as_posix()
                    content = local_storage_device.read_json_folder(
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
            if (pcap):
                if (binding):
                    field = binding[0]['name']
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % (field)
                    folder_path = Path(self.resources).joinpath(
                        Path(pcap).parent.stem, Path(pcap).stem).as_posix()
                    content = self.sc.read_json_folder(folder_path)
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
            update_rule_device = Remote(
                **jsonpath(self.params, '$..update_rule_device')[0])
            send_data_device = Remote(
                **jsonpath(self.params, '$..send_data_device')[0])
            count_hits_device = Remote(
                **jsonpath(self.params, '$..count_hits_device')[0])
            local_storage_device = Remote(
                **jsonpath(self.params, '$..local_storage_device')[0])
            update_rule_script = jsonpath(
                self.params, '$..update_rule_script')[0]
            send_data_script = jsonpath(self.params, '$..send_data_script')[0]
            count_hits_script = jsonpath(
                self.params, '$..count_hits_script')[0]
            count_hit_packets_script = jsonpath(
                self.params, '$..count_hit_packets_script')[0]

            if (rule):
                # 1）上传规则
                update_rule_device.cmd(
                    f'python3 {Path(update_rule_script)} -r {rule}')

                if (pcap):
                    # 2）发送数据包
                    send_data_device.cmd(
                        f'python3 {Path(send_data_script)} -m {mode} -p {pcap}')

                    # 3）等待数据处理完成
                    self._handle_timesleep(local_storage_device)

                    # 4）获取命中及包数
                    count_hit = count_hits_device.cmd(
                        f'python3 {Path(count_hits_script)}')
                    count_hit_packets = local_storage_device.cmd(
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
            update_rule_device = Remote(
                **jsonpath(self.params, '$..update_rule_device')[0])
            send_data_device = Remote(
                **jsonpath(self.params, '$..send_data_device')[0])
            update_rule_script = jsonpath(
                self.params, '$..update_rule_script')[0]
            local_storage_device = Remote(
                **jsonpath(self.params, '$..local_storage_device')[0])
            send_data_script = jsonpath(self.params, '$..send_data_script')[0]

            if (rule):
                # 1）上传规则
                update_rule_device.cmd(
                    f'python3 {Path(update_rule_script)} -r {rule}')
                if (pcap):
                    # 2）发送数据包
                    send_data_device.cmd(
                        f'python3 {Path(send_data_script)} -m {mode} -p {pcap}')

                    # 3）等待数据处理完成
                    self._handle_timesleep(local_storage_device)

                    if (binding):
                        # 3）获取通联
                        field = binding[0]['name']
                        folder_path = Path(self.resources).joinpath(
                            Path(rule).parent.stem, Path(rule).stem).as_posix()
                        content = local_storage_device.read_json_folder(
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
