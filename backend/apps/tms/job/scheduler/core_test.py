# -*- coding: utf-8 -*-
from inspect import isfunction, getmembers
import time

class CoreTest():
    def __init__(self, data) -> None:
        self.data = data,

    def main(self, case):
        time.sleep(10)
        print('gogogo!!!')
        return case
