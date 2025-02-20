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

date_now = now.strftime("%Y-%m-%d %H:%M:%S")

pattern = rf"({abd_date}[\s\S]+{year}[\s\S]+Error|{ymd_date}|{ymd_date_1}|{ymd_date_2}[\s\S]Error)"


def main(hosts, params):
    results = []
    detail = f"执行时间：{date_now}\n"

    try:
        params_obj = json.loads(params)
    except Exception as e:
        detail += f"\n参数解析异常: {str(e)}\n"
        return results, detail

    logs = params_obj.get("logs", [])

    for host in hosts:
        host_str = str(host)
        detail += f"\n执行设备：{host_str}\n"

        # SSH连接异常处理
        try:
            with SSH2(
                host=host.host, username=host.username, password=host.password
            ) as ssh:
                for log in logs:
                    command = log.get("command")
                    if not command:
                        continue

                    log_detail = ""
                    try:
                        # 命令执行异常处理
                        result = ssh.cmd(command)
                        if not result:
                            log_detail += f"命令无返回结果: {command}\n"
                            continue

                        # 输出处理异常
                        try:
                            stdout = result.stdout.strip() if result.stdout else ""
                            log_detail += f"{command} 输出:\n{stdout}\n"

                            # 正则匹配异常处理
                            try:
                                if re.search(pattern, stdout, re.I | re.M | re.S):
                                    results.append(
                                        {
                                            "host": host,
                                            "title": log.get("title"),
                                            "message": f"{command}：\n{stdout}",
                                        }
                                    )
                            except Exception as e:
                                log_detail += f"正则匹配失败: {str(e)}\n"

                        except AttributeError as e:
                            log_detail += f"输出解析失败: {str(e)}\n"

                    except Exception as e:
                        log_detail += f"命令执行失败: {str(e)}\n"

                    finally:
                        detail += log_detail

        except Exception as e:
            detail += f"SSH连接失败: {str(e)}\n"

    return results, detail
