
import re
from apps.oms.host.models import Host
from utils.ssh import SSH2

logs = [
    {
        "log":"/var/log/messages",
        "tails":20,
        "pattern":r"[error]"
     }
]

def collect_error_logs(host,username,password,log="/var/log/messages",tails=20,pattern=r"[error]"):
    with SSH2(host=host,username=username,password=password) as ssh:
        command = f"tail -n {tails} {log}"
        results = ssh.cmd(command)
        matches = re.findall(pattern,results.stdout,re.I|re.M|re.S)
        if matches:
            return matches[-1]
        else:
            None


def main():
    result =[]
    hosts = Host.objects.filter(status='0')
    for host in hosts:
        for log in logs:
            result.append(collect_error_logs(host.host,host.username,host.password,log.get('log'),log.get('tails'),log.get('pattern')))
    result =  [{
        "host":"",
        "ctime":"",
        "message":
            "在Python的subprocess模块中，当capture_output=True（或stdout=subprocess.PIPE和/或stderr=subprocess.PIPE）时，子进程的标准输出和/或标准错误会被捕获并存储为字符串。如果子进程输出的是非GBK编码的文本（比如UTF-8），而你没有指定正确的编码，就会出现这种解码错误。为了解决这个问题，你可以在subprocess.run调用中指定encoding参数，以确保使用正确的编码来解码子进程的输出。由于Python脚本通常使用UTF-8编码，你可以尝试将encoding设置为"
        },{
        "host":"",
        "ctime":"",
        "message":
            "在Python的subprocess模块中，当capture_output=True（或stdout=subprocess.PIPE和/或stderr=subprocess.PIPE）时，子进程的标准输出和/或标准错误会被捕获并存储为字符串。如果子进程输出的是非GBK编码的文本（比如UTF-8），而你没有指定正确的编码，就会出现这种解码错误。为了解决这个问题，你可以在subprocess.run调用中指定encoding参数，以确保使用正确的编码来解码子进程的输出。由于Python脚本通常使用UTF-8编码，你可以尝试将encoding设置为"
        }]
    return result
