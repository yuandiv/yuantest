import re
import json
import traceback
import subprocess
from utils.ssh import SSH
from pathlib import Path

class Client():
    def cmd(self, cmd):
        """执行命令"""
        ret = subprocess.run(cmd, shell=True, stdout=subprocess.PIPE,
                             stderr=subprocess.PIPE, encoding='utf-8')
        return ret.stdout if (ret.returncode == 0) else ret.stderr


class Remote(SSH):
    def __init__(self, host, username, password, port=22) -> None:
        super().__init__(host, username, password, port)

    def cp(self, src, dst):
        self.cmd('cp %s %s' % (src, dst))

    def rm(self, dst):
        self.cmd('rm -rf %s/*' & (dst))

    def mv(self, src, dst):
        self.cmd('mkdir -p %s' % (dst))
        self.ll(dst)
        self.cmd('mv -n %s* %s' % (src, dst))

    def ll(self, dir: str):
        rs = self.cmd('ll %s' % (dir))
        return re.findall(r'.*\d+:\d+\s(.*)\r\n', rs)

    def dusb(self, exclude=None):
        command = 'du -sb --exclude %s' % (exclude) if exclude else 'du -sb'
        rs = self.cmd(command)
        rs = re.search(r'\r\n(\d*)\s+', rs)
        return int(rs.group(1))

    def md5sum(self, dir):
        rs = self.cmd('md5sum %s' % (dir))
        return re.findall(r'\w+\s\w+', rs)

    def upload(self, localpath, remotepath):
        self.sftp.put(localpath=localpath, remotepath=remotepath)

    def download(self, localpath, remotepath):
        self.sftp.get(remotepath=remotepath, localpath=localpath)

    def send_pcap(self, network: str = None, pcap: str = None, speed: int = 5000):
        pcap = '%s/*' % (pcap) if (Path(pcap).is_dir()) else pcap
        rs = self.cmd(f'tcpreplay -i {network} -p {speed} -l 1 {pcap}')
        rs = re.search(r'Successful packets:\s+(\d*)', rs)
        return True if (rs and int(rs.group(1)) > 0) else False

    def read_file(self, file: Path = None, mode='content'):
        content = ''
        with self.sftp.open(file, 'r') as f:
            if (mode == 'content'):
                content = f.read()
            else:
                content = f.readlines()
            try:
                return content.decode(encoding='utf-8', errors='ignore')
            except (UnicodeError, AttributeError):
                return content

    def edit_file(self, file: Path = None, content: str = ''):
        self.cmd('cd %s' % (file.parent))
        self.cmd('touch %s' % (file.name))
        self.cmd('echo %s > %s' % (content, file.name))

    def read_json_file(self, file_path: Path = None):
        try:
            # 如果文件为标准 JSON，直接loads
            content = self.read_file(file_path)
            json_obj = json.loads(content)
        except:
            try:
                # 如果文件中一行为一个JSON，则进行组装
                content = self.read_file(file_path, 'lines')
                json_obj = json.loads('[' + ','.join(content) + ']')
            except:
                raise Exception(f'{file_path} 文件读取失败:\n' +
                                traceback.format_exc())
        return json_obj

    def read_json_folder(self, folder_path: Path = None):
        json_obj_list = []
        for file in self.ll(folder_path):
            file = file.strip().strip('"').strip("'")
            file_path = Path(folder_path).joinpath(file).as_posix()
            json_obj = self.read_json_file(file_path)
            if (isinstance(json_obj, list)):
                json_obj_list = json_obj_list + json_obj
            elif (isinstance(json_obj, dict)):
                json_obj_list.append(json_obj)
        return json_obj_list
