# -*- coding: utf-8 -*-
from inspect import isfunction, getmembers

class CoreTest():
    def __init__(self, env, dut, cron, params, script) -> None:
        self.env = env
        self.dut = dut
        self.cron = cron
        self.params = params
        self.script = script

    def main(self, case):
        print('gogogo!!!')
        return case
