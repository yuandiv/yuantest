import re
import time
import logging
import paramiko
import subprocess


class Client():

    def cmd(self, cmd):
        """执行命令"""
        ret = subprocess.run(cmd, shell=True, stdout=subprocess.PIPE,
                             stderr=subprocess.PIPE, encoding='utf-8')
        return ret.stdout if (ret.returncode == 0) else ret.stderr


class SSH:
    def __init__(self, host, username, password, port=22) -> None:
        self.__ssh = paramiko.SSHClient()
        self.__ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
        self.__ssh.connect(hostname=host, username=username,
                           password=password, port=port)
        self.channel = self.__ssh.invoke_shell()
        self.transport = paramiko.Transport(host, port)
        self.transport.connect(username=username, password=password)
        self.sftp = paramiko.SFTPClient.from_transport(self.transport)
        time.sleep(2)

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
                logging.info(recv)
                rrecv = rrecv + recv
                if re.search(keywords, recv):
                    break
        except:
            logging.error('Error:Command Error!')
        return recv

    def upload(self, localpath, remotepath):
        self.sftp.put(localpath=localpath, remotepath=remotepath)

    def download(self, localpath, remotepath):
        self.sftp.get(remotepath=remotepath, localpath=localpath)

    def read_file(self, file):
        content = ''
        with self.sftp.open(file) as f:
            for line in f:
                content += line
        return content

    def send_pcap(self, pcap):
        res = self.cmd(f'tcpreplay -i enp61s0f0 -t -l 1 {pcap}')
        search_obj = re.search('Successful packets:\s+(\d*)', res)
        if (search_obj and int(search_obj.group(1)) > 0):
            return True
        else:
            raise FileNotFoundError(f"Send {pcap} failed!")

    def ll(self, dir):
        self.cmd('cd %s' % (dir))
        res = self.cmd('ll')
        return re.sub('.*\d+:\d+\s', '', res).split('\r\n')

    def __exit__(self, exc_type, exc_val, exc_tb):
        self.__ssh.close()
        self.transport.close()

    def __enter__(self):
        return self
