import re
from datetime import datetime
from apps.oms.host.models import Host
from utils.ssh import SSH2

logs = [{"log": "/var/log/messages", "tails": 20, "pattern": r"[error]"}]


def collect_message(host, log="/var/log/messages", tails=20, pattern=r"[error]"):
    with SSH2(host=host.host, username=host.username, password=host.password) as ssh:
        command = f"tail -n {tails} {log}"
        results = ssh.cmd(command)
        matches = re.findall(pattern, results.stdout, re.I | re.M | re.S)
        if matches:
            return {
                "host": host,
                "create_time": datetime.now(),
                "message": matches[-1],
            }
        else:
            None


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
            )
            result.append(message)
    return result
