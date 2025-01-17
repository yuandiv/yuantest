from utils.ssh import *
from datetime import datetime


def collect_error_logs(host, username, password):
    with SSH(host=host, username=username, password=password) as ssh:
        cmd = ""
        rs = ssh.cmd(cmd)
        return rs
