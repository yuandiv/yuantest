import os
import re
import time
import logging
import paramiko
import subprocess
from pathlib import Path
# 远程模式
class SSH:
    def __init__(self, host, username, password, port=22) -> None:
        self.ssh = paramiko.SSHClient()
        self.ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
        self.ssh.connect(hostname=host, username=username,
                           password=password, port=port)
        self.channel = self.ssh.invoke_shell()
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
                buf = self.channel.recv(1024*1024).decode(encoding='utf-8',errors="ignore")
                # 处理特殊字符和 ANSI 控制字符
                buf = re.sub(r'\x1b\[([0-9]{1,2}(;[0-9]{1,2})?)?[m|K]?', '', buf)
                # 处理Last login
                buf = re.sub(r'Last login:.*from\s\d+\.\d+\.\d+\.\d+\r\r\n','', buf)
                count = count + 1
                logging.info(buf)
                rrecv = rrecv + buf
                if re.search(keywords, buf):
                    break
        except Exception as ex:
            logging.error('Error:Command Error!')
            rrecv += str(ex)
        return rrecv
    
    def cp(self,src,dst):
        self.cmd('cp %s %s'%(src,dst))

    def rm(self,dst):
        self.cmd('rm -rf %s/*'&(dst))
    
    def mv(self,src,dst):
        self.cmd('mkdir -p %s'%(dst))
        self.ll(dst)
        self.cmd('mv -n %s* %s'%(src,dst))

    def ll(self, dir:str):
        rs = self.cmd('ll %s' % (dir))
        return re.findall(r'.*\d+:\d+\s(.*)\r\n',rs)
    
    def dusb(self,exclude=None):
        command = 'du -sb --exclude %s'%(exclude) if exclude else 'du -sb'
        rs = self.cmd(command)
        rs = re.search(r'\r\n(\d*)\s+',rs)
        return int(rs.group(1))
    
    def upload(self, localpath, remotepath):
        self.sftp.put(localpath=localpath, remotepath=remotepath)

    def download(self, localpath, remotepath):
        self.sftp.get(remotepath=remotepath, localpath=localpath)

    def read_file(self, file=None,mode='content'):
        content = ''
        with self.sftp.open(file,'r') as f:
            if(mode=='content'):
                content=f.read()
            else:
                content=f.readlines()
            try:
                return content.decode(encoding='utf-8',errors='ignore')
            except(UnicodeError,AttributeError):
                return content

    def edit_file(self,file:Path=None,content:str=''):
        self.cmd('cd %s'%(file.parent))
        self.cmd('touch %s'%(file.name))
        self.cmd('echo %s > %s'%(content,file.name))

    def send_pcap(self,network:str=None, pcap:str=None, speed:int=5000):
        pcap = '%s/*'%(pcap) if(Path(pcap).is_dir()) else pcap
        rs = self.cmd(f'tcpreplay -i {network} -p {speed} -l 1 {pcap}')
        rs = re.search(r'Successful packets:\s+(\d*)',rs)
        return True if(rs and int(rs.group(1))>0) else False

    def __exit__(self, exc_type, exc_val, exc_tb):
        self.transport.close()
        self.channel.close()
        self.ssh.close()
        
    def __enter__(self):
        return self

# 本地模式
class Client():
    def cmd(self, cmd):
        """执行命令"""
        ret = subprocess.run(cmd, shell=True, stdout=subprocess.PIPE,
                             stderr=subprocess.PIPE, encoding='utf-8')
        return ret.stdout if (ret.returncode == 0) else ret.stderr
    