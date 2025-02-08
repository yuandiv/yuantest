import re
from datetime import datetime
from apps.oms.host.models import Host
from utils.ssh import SSH2

now = datetime.now()
year = now.strftime("%Y")
abd_date = now.strftime("%a %b %d")
ymd_data = now.strftime("%y-%m-%d")

logs = [
    {
        "log": "/var/log/messages",
        "tails": 1,
        "pattern": rf"[\s\S]+(error|failed)",
        "title": "系统日志",
    }
]


def collect_message(
    host, log="/var/log/messages", tails=20, pattern=r"[\s\S]+(error|failed)", title=""
):
    with SSH2(host=host.host, username=host.username, password=host.password) as ssh:
        command = f"tail -n {tails} {log}"
        results = ssh.cmd(command)
        if results:
            match_obj = re.search(pattern, results.stdout, re.I | re.M | re.S)
            if match_obj:
                return {
                    "host": host,
                    "title": title,
                    "message": f"{log}：{match_obj.group()}",
                }


def main():
    result = []
    hosts = Host.objects.filter(status="0")
    for host in hosts:
        for log in logs:
            message = collect_message(
                host,
                log.get("log"),
                log.get("tails"),
                log.get("pattern"),
                log.get("title"),
            )
            result.append(message)
    return result
