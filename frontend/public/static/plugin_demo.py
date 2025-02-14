import re
import json
from datetime import datetime
from utils.ssh import SSH2

now = datetime.now()
year = now.strftime("%Y")
abd_date = now.strftime("%a %b %d")
ymd_date = now.strftime("%y-%m-%d")
ymd_date_1 = now.strftime("%y/%m/%d")
ymd_date_2 = now.strftime("%y.%m.%d")

pattern = rf"({abd_date}[\s\S]+{year}[\s\S]+Error|{ymd_date}|{ymd_date_1}|{ymd_date_2}[\s\S]Error)"


def main(hosts, params):
    result = []
    detail = ""
    params_obj = json.loads(params)
    logs = params_obj.get("logs")

    for host in hosts:
        detail = detail + f"当前设备：{str(host)}\n"
        for log in logs:
            message, detail = collect_message(
                host, log.get("title"), log.get("command"), detail
            )
            if message:
                result.append(message)
    return result, detail


def collect_message(host, title="系统日志", command=None, detail=None):
    if command:
        with SSH2(
            host=host.host, username=host.username, password=host.password
        ) as ssh:
            result = ssh.cmd(command)
            if result:
                new_detail = detail + f"{command}:\n{result.stdout}\n"
                match_obj = re.search(pattern, result.stdout, re.I | re.M | re.S)
                if match_obj:
                    return (
                        {
                            "host": host,
                            "title": title,
                            "message": f"{command}：\n{result.stdout}",
                        },
                        new_detail,
                    )
                else:
                    return (None, new_detail)
            else:
                return (None, detail)
