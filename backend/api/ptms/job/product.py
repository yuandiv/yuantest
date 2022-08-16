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

err_type = {
    'expect_err': 'EXPECT ERROR',
    'actual_err': 'LOG ERROR',
    'file_err': 'FILE ERROR',
    'pcap_err': 'PCAP ERROR',
    'rule_err': 'RULE ERROR',
    'type_err': 'TYPE ERROR',
    'value_err': 'VALUE ERROR',
    'exception': 'EXCEPTION OCCURS'
}

status = {
    'norun': '0',
    'runing': '1',
    'success': '2',
    'blcok': '3',
    'failed': '4',
}


def flatten(items: list):
    """yield items from any nested iterable"""
    for x in items:
        if isinstance(x, list):
            yield from flatten(x)
        else:
            yield x


class Analysis():
    def __init__(self, data, *args, **kwargs) -> None:
        self.data = data

    def get_actual_offline(self, case):
        actual = {}
        protocol = case['protoName'].replace('_', '-')
        target_folder = self.data['target']
        for file in os.listdir(target_folder):
            if (re.search(f'log.\d+.{protocol}.json', file, re.I)):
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
            actual = list(
                filter(None, list(map(mac_obj, self.get_actual_online(case)))))
        else:
            actual = list(
                filter(None, list(map(mac_obj, self.get_actual_offline(case)))))
        if any(actual):
            actual = pd.DataFrame(actual).sort_values(
                by='srcmac').loc[:, field].dropna().values.tolist() if any(actual) else actual
        if (self.data['isline'] == 'N'):
            actual = list(flatten(actual))
        return actual

    def check(self, case):
        state = status['runing']
        type = err_type['value_err']
        expect = case['expect']
        expect = [expect] if expect and not isinstance(
            expect, list) else expect
        acutal = None
        detail = ''
        try:
            acutal = self.get_actual(case)
            params = json.loads(self.data['params'])
            if diff := DeepDiff(expect, acutal, **params):
                if jsonpath(diff, '$..old_type') or jsonpath(diff, '$..new_type'):
                    type = err_type['type_err']
                detail = str(diff).replace('old_', 'expect_')
                state = status['failed']
            else:
                state = status['success']
                type = "SUCCESS"
        except:
            type = err_type['exception']
            state = status['block']
            detail = traceback.format_exc()
        detail = type + "\n" + detail
        case['status'] = state
        case['actual'] = acutal
        case['detail'] = detail
        return case


class Filtering():
    def __init__(self, data, *args, **kwargs) -> None:
        self.data = data
        self.kwargs = kwargs

    def copy_file(self, file):
        host = self.kwargs.get('host')
        username = self.kwargs.get('username')
        password = self.kwargs.get('password')
        port = self.kwargs.get('port')
        with SSH(host, username, password, port) as ssh:
            res = ssh.cmd(f'll {file}')
            pass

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
        state = status['runing']
        type = err_type['value_err']
        expect = case['expect']
        actual = None
        detail = ''
        try:
            actual = self.get_actual(case)
            if (int(expect) == actual):
                state = status['success']
                type = "SUCCESS"
            else:
                state = status['failed']
        except:
            state = status['block']
            type = err_type['exception']
            detail = traceback.format_exc()

        detail = type + "\n" + detail
        case['status'] = state
        case['actual'] = actual
        case['detail'] = detail
        return case
