# -*- coding: utf-8 -*-
# --- 业务处理逻辑 ---

import os
import re
import json
import traceback
# import pandas as pd
# import numpy as np
from pathlib import Path
from telnetlib import Telnet
# from deepdiff import DeepDiff
from jsonpath import jsonpath
from .ssh import SSH
from .file import File
from api.tms.utils.status import Status


class CoreTest():
    def __init__(self, env, dut, cron, params, script) -> None:
        self.env = env
        self.dut = dut
        self.cron = cron
        self.params = params
        self.script = script

    def main(self, case):
        return case