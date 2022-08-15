# -*- coding: utf-8 -*-

import os
import re
import json
import traceback
import pandas as pd
import numpy as np
from pathlib import Path
from tools.file import File
from telnetlib import Telnet
from deepdiff import DeepDiff
from jsonpath import jsonpath
from tools.ssh import SSH
from api.ptms.job.operate import Operate

err_type = {
    'expect_err': 'EXPECT ERROR',
    'actual_err': 'LOG ERROR',
    'upload_err': 'FILE UPLOAD ERROR',
    'pcap_err': 'PCAP ERROR',
    'rule_err': 'RULE ERROR',
    'type_err': 'TYPE ERROR',
    'value_err': 'VALUE ERROR',
}

def flatten(items: list):
    """yield items from any nested iterable"""
    for x in items:
        if isinstance(x, list):
            yield from flatten(x)
        else:
            yield x

class Analysis():
    def __init__(self, data,*args, **kwargs ) -> None:
        self.data = data

    def get_actual_offline(self, case):
        actual = None
        protocol = case['protoName'].replace('_','-')
        target_folder = self.data['target']
        for file in os.listdir(target_folder):
            if(re.search(f'log.\d+.{protocol}.json',file,re.I)):
                actual = File(Path(target_folder).joinpath(file)).read_json()
                break
        return actual

    def get_actual_online(self,):
        product = json.loads(self.data['product'])
        pass

    def get_actual(self, case):
        field = case['fieldName']

        def mac_obj(x): 
            return {'srcmac': jsonpath(x, '$..src_ip')[0], 'dstmac': jsonpath(x, '$..dst_ip')[
            0], field: jsonpath(x, '$..{}'.format(field))} if jsonpath(x, '$..{}'.format(field)) else None
        
        if (self.data['isdt'] == 'Y'):
            actual = list(filter(None, list(map(mac_obj, self.get_actual_online(case)))))
        else:
            actual = list(filter(None, list(map(mac_obj, self.get_actual_offline(case)))))
        
        actual = pd.DataFrame(actual).sort_values(
            by='srcmac').loc[:, field].dropna().values.tolist() if any(actual) else actual

        if (self.data['isline'] == 'N'):
            actual = list(flatten(actual))
        return actual

    def check(self, case):
        status = "1"
        type = err_type['value_err']
        expect = case['expect']
        expect = [expect] if expect and not isinstance(
            expect, list) else expect
        acutal = None
        try:
            acutal = self.get_actual(case)
            params = json.loads(self.data['params'])
            if diff := DeepDiff(expect, acutal, **params):
                if jsonpath(diff, '$..old_type') or jsonpath(diff, '$..new_type'):
                    type = err_type['type_err']
                detail = str(diff).replace('old_', 'expect_').replace(
                    'new_', 'actual_').replace('root[', 'actual[')
                status = "4"
            else:
                status = "2"
                type = "SUCCESS"
        except:
            status = "3"
            detail = traceback.format_exc()
        detail = type + "\n" + detail
        case['status'] = status
        case['actual'] = acutal
        case['detail'] = detail
        return case

class Filtering():
    def __init__(self, data,*args, **kwargs) -> None:
        self.data = data

    def upload_file(self, ssh):
        pass

    def send_pcap(self, pcap):
        pass

    def get_hit_count(self):
        pass

    def get_actual(self, case):
        acutal = None
        pcap = os.path.basename(case['pcap'])
        ppcap = os.path.dirname(pcap) + '/'
        with SSH(self.host, self.username, self.password, self.port) as ssh:
            if (not pcap in ssh.ll(ppcap)):
                return {'status': False, 'type': err_type['pcap_err'], 'actual': None, 'detail': 'Load pcap failed'}
            if (not self.upload_file(ssh)):
                return {'status': False, 'type': err_type['upload_err'], 'actual': None, 'detail': 'Upload file failed'}
            if (self.send_pcap()):
                acutal = self.get_hit_count()
        return acutal

    def check(self, case):
        status = False
        type = err_type['value_err']
        expect = case['expect']
        detail = None
        try:
            acutal = self.get_actual(case)
            if (int(expect) == acutal):
                status = True
                type = "SUCCESS"
        except:
            detail = traceback.format_exc()
        return {'status': status, 'type': type, 'actual': acutal, 'detail': detail}

class Run(Operate):
    def get_obj(self, data):
        env = json.loads(data['env'])
        if (data['group'] == '0'):
            obj = Analysis(data=data, **env)
        else:
            obj = Filtering(data=data, **env)
        return obj

    def main(self):
        i = 0
        progress = 0
        try:
            self.update_job_progress(progress=progress)
            self.update_job_stauts(status=1)
            obj = self.get_obj(self.data)
            joblog_id = self.init_joblog().id
            self.init_testlog(joblog_id)
            total_cases = len(self.cases)
            for case in self.cases:
                case = obj.check(case)
                i += 1
                progress = (i/total_cases)*100
                self.update_job_progress(progress=progress)
                self.update_testlog_result(joblog_id, case)
                self.update_joblog_result(joblog_id)
        except:
            self.update_job_stauts(status=3)
        self.update_job_stauts(status=2)
        