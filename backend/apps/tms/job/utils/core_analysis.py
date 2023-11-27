# -*- coding: utf-8 -*-

from enum import Enum


class Analysis(Enum):
    TODO = '0'  # 待分析
    ENV = '1'  # 环境问题
    CASE = '2'  # 用例问题
    SCRIPT = '3'  # 脚本问题
    BUG = '3'  # 产品缺陷
