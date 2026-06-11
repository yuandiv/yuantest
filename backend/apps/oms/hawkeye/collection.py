from utils.ssh import SSH
from datetime import datetime


# 按 OS 类型定义默认采集命令模板
DEFAULT_COMMANDS = {
    "0": [  # Linux
        "dmesg | tail -100",
        "journalctl -p err --since '1 hour ago' 2>/dev/null || echo 'journalctl not available'",
        "tail -100 /var/log/syslog 2>/dev/null || tail -100 /var/log/messages 2>/dev/null || echo 'syslog not available'",
    ],
    "1": [  # Windows
        'powershell -Command "Get-EventLog -LogName System -EntryType Error -Newest 50 2>$null; if ($LASTEXITCODE -ne 0) { Write-Output \'EventLog not available\' }"',
    ],
}


def collect_error_logs(host_obj, custom_commands=None):
    """
    通过 SSH 连接主机采集错误日志

    Args:
        host_obj: Host 模型实例
        custom_commands: 自定义命令列表，为 None 时使用默认模板

    Returns:
        list: 采集结果列表，每项为 {"title": str, "message": str}
    """
    results = []
    password = host_obj.get_password()
    pkey = host_obj.pkey
    pkey_passwd = host_obj.get_pkey_passwd()

    try:
        if host_obj.vtype == 0:
            ssh = SSH(
                host=host_obj.address,
                username=host_obj.username,
                password=password,
                port=host_obj.port or 22,
            )
        else:
            # 密钥认证使用 paramiko 直接连接
            import paramiko
            import io

            ssh_client = paramiko.SSHClient()
            ssh_client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
            pkey_obj = paramiko.RSAKey.from_private_key(
                io.StringIO(pkey), password=pkey_passwd
            )
            ssh_client.connect(
                hostname=host_obj.address,
                username=host_obj.username,
                pkey=pkey_obj,
                port=host_obj.port or 22,
            )
            # 包装为兼容 SSH 类的简单对象
            ssh = _ParamikoWrapper(ssh_client)

        # 确定采集命令
        commands = custom_commands or DEFAULT_COMMANDS.get(host_obj.os, DEFAULT_COMMANDS["0"])

        for cmd in commands:
            try:
                output = ssh.cmd(cmd)
                title = cmd.split("|")[0].strip()[:50] if "|" in cmd else cmd[:50]
                results.append({
                    "title": title,
                    "message": output.strip() if output else "(无输出)",
                })
            except Exception as e:
                results.append({
                    "title": cmd[:50],
                    "message": f"执行失败: {str(e)}",
                })

        ssh.close()

    except Exception as e:
        results.append({
            "title": "连接失败",
            "message": f"无法连接到 {host_obj.address}: {str(e)}",
        })

    return results


class _ParamikoWrapper:
    """包装 paramiko SSHClient 使其兼容 SSH 类的 cmd/close 接口"""

    def __init__(self, ssh_client):
        self.ssh_client = ssh_client

    def cmd(self, cmd, **kwargs):
        stdin, stdout, stderr = self.ssh_client.exec_command(cmd)
        output = stdout.read().decode("utf-8", errors="ignore")
        error = stderr.read().decode("utf-8", errors="ignore")
        return output + error if error else output

    def close(self):
        self.ssh_client.close()
