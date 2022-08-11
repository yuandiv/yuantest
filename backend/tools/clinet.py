import subprocess


class Client():

    def cmd(self, cmd):
        """执行命令"""
        ret = subprocess.run(cmd, shell=True, stdout=subprocess.PIPE,
                             stderr=subprocess.PIPE, encoding='utf-8')
        return ret.stdout if (ret.returncode == 0) else ret.stderr
