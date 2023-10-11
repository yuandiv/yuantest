# -*- coding: utf-8 -*-

import re
import ast
import json
import traceback
from pathlib import Path
from string import Template 
from jsonpath import jsonpath
from datetime import datetime
from utils.terminal import Remote
from utils.difflib import CoreDiff
from utils.jsonsearch import search_all_values
from .core_result import *

class CoreTest():
    def __init__(self, instance) -> None:
        self.scene = instance.get('scene')
        self.prescript = instance.get('prescript')
        self.postscript = instance.get('postscript')
        self.params = instance.get('params')
        self.params = json.loads(self.params)

    def _step_exec(self, step=None, handle_step_func=None):
        compare = jsonpath(self.params, '$..compare')[0]
        if (step.get('exp')):
            try:
                step = handle_step_func(step) if (
                    handle_step_func) else self._handle_step_default(step)
                diff = CoreDiff(self._handle_step_base(step.get('exp')),
                                self._handle_step_base(step.get('actual')), **compare)
                step['result'] = Result.PASS.value if diff.compare() else Result.FAIL.value
                step['detail'] = step['detail'] + f'比对差异：\n{str(diff)}'
            except:
                step["result"] = Result.BLOCK.value
                step['detail'] = step['detail'] + traceback.format_exc()
        return step

    def _handle_step_base(self, step):
        try:
            
            item = ast.literal_eval(step)
            # 处理不可见字符版本，理论上会增加比对耗时
            return item if (isinstance(item, list)) else [item]
        except:
            return step

    def _handle_step_default(self, step):
        try:
            step['detail'] = ''
            step['actual'] = []
        except Exception as ex:
            raise Exception(f'实际值提取异常：{str(ex)}')
        return step

    def _handle_json_actual(self, dut:Remote, field, pcap):
        # 资源文件路径
        resource = jsonpath(self.params, '$..resource')[0]
        # 资源文件检索模板
        deep_resource = jsonpath(self.params, '$..deep_resource')[0]
        # 大写写转换
        lowercase = jsonpath(self.params, '$..lowercase')[0] if jsonpath(self.params, '$..lowercase') else False
        uppercase = jsonpath(self.params, '$..uppercase')[0] if jsonpath(self.params, '$..uppercase') else False
        # 精准比对：确保五元组一致再比对
        accurate = jsonpath(self.params, '$..accurate')[0] if jsonpath(self.params, '$..accurate') else []
        datetime_format = jsonpath(self.params, '$..datetime_format')[0] if(jsonpath(self.params, '$..datetime_format')) else True
        duplicate_check = jsonpath(self.params, '$..duplicate_check')[0] if jsonpath(self.params, '$..duplicate_check') else False

        template = Template(deep_resource)
        datetime_format = "02d" if(datetime_format) else "01d"
        deep_resource = template.substitute(
            proto=Path(pcap).parent.stem,
            pcap=Path(pcap).stem,
            year=datetime.now().year,
            month=f'{datetime.now().month:{datetime_format}}',
            day=f'{datetime.now().day:{datetime_format}}',
            hour=f'{datetime.now().hour:{datetime_format}}',
            minute=f'{datetime.now().minute:{datetime_format}}',
            second=f'{datetime.now().second:{datetime_format}}'
        )
        deep_resource = deep_resource.lower() if (lowercase) else deep_resource
        deep_resource = deep_resource.upper() if (uppercase) else deep_resource
        deep_resource = Path(resource).joinpath(deep_resource).as_posix()
        json_object = dut.json_in_folder(deep_resource, duplicate_check)
        return ''.join(search_all_values(json_object, field, accurate))

    def _handle_step_jx(self, step):
        try:
            step['detail'] = ''
            step['actual'] = []
            pcap = step.get('pcap')
            binding = step.get('binding')
            dut = Remote(**jsonpath(self.params, '$..dut')[0])
            if (pcap):
                if (binding):
                    field = binding[0]['name']
                    step['actual'] = self._handle_json_actual(dut, field, pcap)
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % (binding)
                else:
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{str(ex)}')
        finally:
            dut.close()
        return step

    def _handle_step_hy(self, step):
        try:
            step['detail'] = ''
            step['actual'] = []
            pcap = step.get('pcap')
            binding = step.get('binding')
            dut = Remote(**jsonpath(self.params, '$..dut')[0])
            if (pcap):
                if (binding):
                    field = binding[0]['name']
                    step['actual'] = self._handle_json_actual(dut, field, pcap)
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % (field)
                else:
                    step['detail'] = step['detail'] + "绑定信息：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{str(ex)}')
        finally:
            dut.close()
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
            dut = Remote(**jsonpath(self.params, '$..dut')[0])
            online = jsonpath(self.params, '$..online')[0]
            update_rule_script = Path(jsonpath(
                self.params, '$..update_rule_script')[0]).as_posix()
            send_data_script = Path(
                jsonpath(self.params, '$..send_data_script')[0]).as_posix()
            count_hits_packets_script = Path(jsonpath(
                self.params, '$..count_hits_packets_script')[0]).as_posix()
            # 资源文件路径
            resource = jsonpath(self.params, '$..resource')[0]

            if (rule):
                # 1）上传规则
                update_info = dut.cmd(f"python3 {update_rule_script} -r '{rule}'")
                if(re.search('规则加载失败', update_info)):
                    step['detail'] = step['detail'] + "样本规则：%s\n"%(update_info)
                else:
                    if (pcap):
                        # 2）发送数据包
                        command = f"python3 {send_data_script} -o {online} -p '{pcap}' -r {resource}" if (
                            resource) else f"python3 {send_data_script} -o {online} -p '{pcap}'"
                        dut.cmd(command)

                        # 4）获取命中及包数
                        count_hits_packets_script = dut.cmd(
                            f'python3 {count_hits_packets_script} -o {online}')
                        match_obj = re.search(
                            r'\r\n\-(\[[\S\s]+\])\-', count_hits_packets_script)
                        count_hits_packets_script = match_obj.group(
                            1) if (match_obj) else '[]'
                        step['actual'] = count_hits_packets_script
                    else:
                        step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本规则：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{str(ex)}')
        finally:
            dut.close()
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
            dut = Remote(**jsonpath(self.params, '$..dut')[0])
            online = jsonpath(self.params, '$..online')[0]
            update_rule_script = Path(jsonpath(
                self.params, '$..update_rule_script')[0]).as_posix()
            send_data_script = Path(
                jsonpath(self.params, '$..send_data_script')[0]).as_posix()
            # 资源文件路径
            resource = jsonpath(self.params, '$..resource')[0]
            if (rule):
                # 1）上传规则
                update_info = dut.cmd(f"python3 {update_rule_script} -r '{rule}'")
                if(re.search('规则加载失败',update_info)):
                    step['detail'] = step['detail'] + "样本规则：%s\n"%(update_info)
                else:
                    if (pcap):
                        # 2）发送数据包
                        dut.cmd(
                            f"python3 {send_data_script} -o {online} -p '{pcap}' -r {resource}")

                        if (binding):
                            # 3）获取通联
                            field = binding[0]['name']
                            step['actual'] = self._handle_json_actual(dut, field, pcap)
                            step['detail'] = step['detail'] + "绑定信息：%s\n" % (field)
                        else:
                            step['detail'] = step['detail'] + "绑定信息：%s\n" % ('空')
                    else:
                        step['detail'] = step['detail'] + "样本数据：%s\n" % ('空')
            else:
                step['detail'] = step['detail'] + "样本规则：%s\n" % ('空')
        except Exception as ex:
            raise Exception(f'实际值提取异常：{str(ex)}')
        finally:
            dut.close()
        return step

    

    def run_step(self, step):
        if (self.scene == '3'):
            return self._step_exec(step, handle_step_func=self._handle_step_jx)
        elif (self.scene == '4'):
            return self._step_exec(step, handle_step_func=self._handle_step_hy)
        elif (self.scene == '5'):
            return self._step_exec(step, handle_step_func=self._handle_step_sx)
        elif (self.scene == '6'):
            return self._step_exec(step, handle_step_func=self._handle_step_tl)
        else:
            return step
        
    def run_prescript(self):
        return exec(self.prescript) if (self.prescript) else None

    def run_postscript(self):
        return exec(self.postscript) if (self.postscript) else None
