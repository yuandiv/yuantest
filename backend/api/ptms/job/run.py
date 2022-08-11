# -*- coding: utf-8 -*-

import os
import json
import traceback
from telnetlib import Telnet
from jsonpath import jsonpath
from deepdiff import DeepDiff
import pandas as pd
import numpy as np
from tools.file import File
from tools.ssh import SSH
from api.ptms.job.initialize import Initialize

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
    def __init__(self, data, host, username, password, port=22) -> None:
        self.data = data
        self.host = host
        self.username = username
        self.password = password
        self.port = port
        self.product = data['product']
        self.isline = data['isline']

    def get_actual_offline(self, field):
        target = File(self.data['target']).read_json()
        def mac_obj(x): return {'srcmac': jsonpath(x, '$..src_ip')[0], 'dstmac': jsonpath(x, '$..dst_ip')[
            0], field: jsonpath(x, '$..{}'.format(field))} if jsonpath(x, '$..{}'.format(field)) else None
        actual = list(filter(None, list(map(mac_obj, target))))
        actual = pd.DataFrame(actual).sort_values(
            by='srcmac').loc[:, field].dropna().values.tolist() if any(actual) else actual
        if (self.isline == '0'):
            actual = list(flatten(actual))
        return actual

    def get_actual_online(self,):
        pass

    def actual(self, case):
        protocol = case['protoName']
        field = case['fieldName']
        if (self.data['isdt'] == '0'):
            actual = self.get_actual_online(protocol, field)
        else:
            actual = self.get_actual_offline(field)
        return actual

    def check(self, case):
        status = False
        type = err_type['value_err']
        expect = case['expect']
        expect = [expect] if expect and not isinstance(
            expect, list) else expect
        try:
            acutal = self.actual(case)
            params = json.loads(self.data['params'])
            if diff := DeepDiff(expect, acutal, **params):
                if jsonpath(diff, '$..old_type') or jsonpath(diff, '$..new_type'):
                    type = err_type['type_err']
                detail = str(diff).replace('old_', 'expect_').replace(
                    'new_', 'actual_').replace('root[', 'actual[')
            else:
                status = True
                type = "SUCCESS"
        except:
            detail = traceback.format_exc()
        return {'status': status, 'type': type, 'actual': acutal, 'detail': detail}

class Filtering():
    def __init__(self, data, host, username, password, port=22) -> None:
        self.data = data
        self.host = host
        self.username = username
        self.password = password
        self.port = port
        self.product = json.loads(data['product'])

    def upload_file(self, ssh):
        upload_path = self.product['upload_path']

    def send_pcap(self, pcap):
        pass

    def get_hit_count(self):
        pass

    def actual(self, case):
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
            acutal = self.actual(case)
            if (int(expect) == acutal):
                status = True
                type = "SUCCESS"
        except:
            detail = traceback.format_exc()
        return {'status': status, 'type': type, 'actual': acutal, 'detail': detail}

class Run():
    def __init__(self, data, cases) -> None:
        self.data = data
        self.cases = cases
        self.job = None
        self.joblog = None

    def get_obj(self, group, data):
        env = json.loads(data['env'])
        if (group == '0'):
            obj = Analysis(data=data, host=env.host, username=env.username,
                           password=env.passwrod)
        else:
            obj = Filtering(data=data, host=env.host, username=env.username,
                            password=env.passwrod)
        return obj

    def main(self):
        data = self.data
        finished_count = data['finished']
        obj = self.get_obj(data['group'], data)
        init_obj = Initialize(reset=False,creator_id=data['creator_id'])
        init_obj.init_joblog(data)
        for case in self.cases:
            res = obj.check(case)
            init_obj.testlog_data[0]['result'] =  res['result']
            init_obj.testlog_data[0]['actual'] =  res['actual']
            init_obj.testlog_data[0]['detail'] =  res['detail']
            init_obj.init_testlog(data,case)
            finished_count += 1
        return {"progress":finished_count}
