# -*- coding: utf-8 -*-
# --- 业务处理逻辑 ---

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
from api.tms.jobtemp.utils.operate import Operate

status = {
    'norun': '0',
    'runing': '1',
    'success': '2',
    'block': '3',
    'failed': '4',
}


def flatten(items: list):
    """yield items from any nested iterable"""
    for x in items:
        if isinstance(x, list):
            yield from flatten(x)
        else:
            yield x


class Env():
    def __init__(self, data, *args, **kwargs) -> None:
        self.data = data
        self.product = kwargs['product']
        self.type = kwargs['type']
        self.host = kwargs['host']
        self.username = kwargs['username']
        self.password = kwargs['password']
        self.port = kwargs['port']


class Analysis(Env):
    def __init__(self, data, *args, **kwargs) -> None:
        super().__init__(data, *args, **kwargs)

    def get_actual(self, case):
        return case

    def check(self, case):
        case['status'] = status['runing']
        case['actual'] = None
        case['detail'] = ''
        try:
            case = self.get_actual(case)
            params = json.loads(
                self.data['params']) if self.data['params'] else {}
            if diff := DeepDiff(case['expect'], case['actual'], **params):
                case['status'] = status['failed']
                case['detail'] += str(diff).replace('old_', 'expect_')
            else:
                case['status'] = status['success']
        except:
            case['status'] = status['block']
            case['detail'] += traceback.format_exc()
        return case


class Filtering(Env):
    def __init__(self, data, *args, **kwargs) -> None:
        super().__init__(data, *args, **kwargs)

    def get_actual(self, case):
        return case

    def check(self, case):
        case['status'] = status['runing']
        case['actual'] = None
        case['detail'] = ''
        try:
            case = self.get_actual(case)
            if (int(case['expect']) == case['actual']):
                case['status'] = status['success']
            else:
                case['status'] = status['failed']
        except:
            case['status'] = status['block']
            case['detail'] += traceback.format_exc()
        return case
