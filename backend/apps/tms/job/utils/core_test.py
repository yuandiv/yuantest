# -*- coding: utf-8 -*-

import re
import ast
import json
import traceback
from pathlib import Path
from string import Template
from utils.terminal import Remote
from jsonpath import jsonpath
from utils.jsonsearch import JsonSearch
from .core_diff import CoreDiff
from .core_result import *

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
                diff = CoreDiff(ast.literal_eval(step.get('exp')),
                                ast.literal_eval(step.get('actual')), **compare)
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
            raise Exception(f'实际值提取异常：{str(ex)}')
        return step

    def _handle_step_jx(self, step):
        try:
            step['detail'] = ''
            step['actual'] = []
            pcap = step.get('pcap')
            binding = step.get('binding')
            dut = Remote(**jsonpath(self.params, '$..dut')[0])
            # 资源文件路径
            resource = jsonpath(self.params, '$..resource')[0]
            # 资源文件检索模板
            deep_resource = jsonpath(self.params, '$..deep_resource')[0]
            # 大写写转换
            lowercase = jsonpath(self.params, '$..lowercase')[0]
            uppercase = jsonpath(self.params, '$..uppercase')[0]

            if (pcap):
                if (binding):
                    field = binding[0]['name']
                    template = Template(deep_resource)
                    deep_resource = template.substitute(proto=Path(pcap).parent.stem,pcap=Path(pcap).stem)
                    deep_resource = deep_resource.lower() if(lowercase) else deep_resource
                    deep_resource = deep_resource.upper() if(uppercase) else deep_resource
                    deep_resource = Path(resource).joinpath(deep_resource).as_posix()
                    content = dut.read_json_folder(deep_resource)
                    json_data = JsonSearch(content)
                    step['actual'] = str(json_data.serach_all_value(field))
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % (field)
                else:
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{str(ex)}')
        return step

    def _handle_step_hy(self, step):
        try:
            step['detail'] = ''
            step['actual'] = []
            pcap = step.get('pcap')
            binding = step.get('binding')
            dut = Remote(**jsonpath(self.params, '$..dut')[0])
            # 资源文件路径
            resource = jsonpath(self.params, '$..resource')[0]
            if (pcap):
                if (binding):
                    field = binding[0]['name']
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % (field)
                    folder_path = Path(resource).joinpath(
                        Path(pcap).parent.stem, Path(pcap).stem).as_posix()
                    content = dut.read_json_folder(folder_path)
                    json_data = JsonSearch(content)
                    step['actual'] = str(json_data.serach_all_value(field))
                else:
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{str(ex)}')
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
            update_rule_script = Path(jsonpath(
                self.params, '$..update_rule_script')[0]).as_posix()
            send_data_script = Path(jsonpath(self.params, '$..send_data_script')[0]).as_posix()
            count_hits_packets_script = Path(jsonpath(
                self.params, '$..count_hits_packets_script')[0]).as_posix()
            # 资源文件路径
            resource =Path(jsonpath(self.params, '$..resource')[0]).as_posix()
            
            if (rule):
                # 1）上传规则
                dut.cmd(
                    f'python3 {update_rule_script} -r {rule}')

                if (pcap):
                    # 2）发送数据包
                    dut.cmd(
                        f'python3 {send_data_script} -m {mode} -p {pcap} -r {resource}')

                    # 4）获取命中及包数
                    count_hits_packets_script = dut.cmd(
                        f'python3 {count_hits_packets_script}')
                    match_obj = re.search(r'\r\n(\[\d+,\s*\d+\])',count_hits_packets_script)
                    count_hits_packets_script = match_obj.group(1) if(match_obj) else '[]'
                    step['actual'] = count_hits_packets_script
                else:
                    step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本规则：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{str(ex)}')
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
            update_rule_script = Path(jsonpath(
                self.params, '$..update_rule_script')[0]).as_posix()
            send_data_script = Path(jsonpath(self.params, '$..send_data_script')[0]).as_posix()
            # 资源文件路径
            resource =Path(jsonpath(self.params, '$..resource')[0]).as_posix()
            # 资源文件检索模板
            deep_resource = jsonpath(self.params, '$..deep_resource')[0]
            # 大写写转换
            lowercase = jsonpath(self.params, '$..lowercase')[0]
            uppercase = jsonpath(self.params, '$..uppercase')[0]
            if (rule):
                # 1）上传规则
                dut.cmd(
                    f'python3 {update_rule_script} -r {rule}')
                if (pcap):
                    # 2）发送数据包
                    dut.cmd(
                        f'python3 {send_data_script} -m {mode} -p {pcap} -r {resource}')

                    if (binding):
                        # 3）获取通联
                        field = binding[0]['name']
                        template = Template(deep_resource)
                        deep_resource = template.substitute(proto=Path(pcap).parent.stem,pcap=Path(pcap).stem)
                        deep_resource = deep_resource.lower() if(lowercase) else deep_resource
                        deep_resource = deep_resource.upper() if(uppercase) else deep_resource
                        deep_resource = Path(resource).joinpath(deep_resource).as_posix()
                        content = dut.read_json_folder(deep_resource)
                        json_data = JsonSearch(content)
                        step['actual'] = str(json_data.serach_all_value(field))
                        step['detail'] = step['detail'] + "绑定信息：%s\n" % (field)
                    else:
                        step['detail'] = step['detail'] + "绑定信息：%s\n" % ('空')
                else:
                    step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本规则：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{str(ex)}')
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
