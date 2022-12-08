# -*- coding: utf-8 -*-
# --- 业务处理逻辑 ---

import os
import re
import json
import traceback
import pandas as pd
import numpy as np
from pathlib import Path
from telnetlib import Telnet
from deepdiff import DeepDiff
from jsonpath import jsonpath
from .ssh import SSH
from .file import File
from api.tms.utils.operate import Operate
from api.tms.utils.status import Status


class CoreTest():
    def __init__(self) -> None:
        pass

    def flatten(self, items: list):
        """yield items from any nested iterable"""
        for x in items:
            if isinstance(x, list):
                yield from self.flatten(x)
            else:
                yield x

    def check(self, obj, case):
        case['status'] = Status.RUNING
        case['actual'] = None
        case['detail'] = ''
        try:
            expects = case['steps']
            case = obj.get_actual(case)
            params = json.loads(case.get('params'))
            if diff := DeepDiff(case['expect'], case['actual'], **params):
                case['status'] = Status.FAILED
                case['detail'] += str(diff).replace('old_', 'expect_')
            else:
                case['status'] = Status.SUCCESS
        except:
            case['status'] = Status.BLOCK
            case['detail'] += traceback.format_exc()
        return case
