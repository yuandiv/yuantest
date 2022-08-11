import re
import time
import logging
import paramiko


class SSH:
    def __init__(self, host, username, password, port=22) -> None:
        self.__ssh = paramiko.SSHClient()
        self.__ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
        self.__ssh.connect(hostname=host, username=username,
                           password=password, port=port)
        self.channel = self.__ssh.invoke_shell()

    def cmd(self, cmd, keywords=r'\[.*\]\#\s*$', times=60):
        """执行命令"""
        count = 0
        rrecv = ''
        try:
            self.channel.send(cmd+"\n")
            while count < times:
                time.sleep(0.5)
                recv = self.channel.recv(100*100*100*100).decode('utf-8')
                recv = recv.replace('\x1b[0m', '')
                recv = recv.replace('\x1b[01;34m', '')
                recv = recv.replace('\x1b[01;31m', '')
                count = count + 1
                rrecv = rrecv + recv
                if re.match(keywords, recv):
                    break
        except:
            logging.error('Error:Command Error!')

    def ll(self, dir):
        self.cmd('cd %s' % (dir))
        res = self.cmd('ll')
        return re.sub('.*\d+:\d+\s', '', res).split('\r\n')

    def __exit__(self, exc_type, exc_val, exc_tb):
        self.__ssh.close()

    def __enter__(self):
        return self
