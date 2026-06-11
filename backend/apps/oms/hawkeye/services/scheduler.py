import sys
import importlib.util
import subprocess
import json
import tempfile
import os
from pathlib import Path
from apps.oms.hawkeye.models import Hawkeye, HawkeyeJob
from apscheduler.schedulers.background import BackgroundScheduler
from apscheduler.triggers.cron import CronTrigger
from django.db import transaction


# 插件执行超时时间（秒）
PLUGIN_TIMEOUT = 300


class CronJobManager:
    def __init__(self):
        self.scheduler = BackgroundScheduler()
        self.scheduler.start()
        # 启动时恢复所有状态为启用的任务
        self._restore_jobs()

    def _restore_jobs(self):
        """从数据库恢复所有 status='0' 的定时任务"""
        active_jobs = HawkeyeJob.objects.filter(status="0")
        for job in active_jobs:
            job_id = str(job.id)
            if not self.get_job(job_id):
                try:
                    self.add_job(
                        job_id,
                        plugin=job.plugin.file.path,
                        hosts=job.hosts.all(),
                        params=job.params,
                        cron=job.cron,
                        dept_belong_id=job.dept_belong_id,
                    )
                except Exception:
                    pass

    def _parse_cron(self, cron_expression: str) -> dict:
        """解析 Cron 表达式为 APScheduler 参数"""
        fields = cron_expression.strip().split()
        field_count = len(fields)

        if field_count not in (5, 6, 7):
            raise ValueError(
                f"Invalid cron format: {cron_expression} (expected 5-7 fields, got {field_count})"
            )

        components = {
            "second": "0" if field_count < 6 else fields[0],
            "minute": fields[0 if field_count < 6 else 1],
            "hour": fields[1 if field_count < 6 else 2],
            "day": fields[2 if field_count < 6 else 3],
            "month": fields[3 if field_count < 6 else 4],
            "day_of_week": fields[4 if field_count < 6 else 5],
            "year": "*" if field_count < 7 else fields[6],
        }

        return components

    def get_job(self, job_id: str):
        return self.scheduler.get_job(job_id)

    def add_job(
        self,
        job_id: str,
        plugin: str,
        hosts: list,
        params: list,
        cron: str,
        dept_belong_id: str,
    ):
        """添加/更新定时任务"""
        parse_cron = self._parse_cron(cron)

        def _execute():
            from apps.oms.hawkeye.notifications import send_alert

            # 使用沙箱方式执行插件
            hawkeye_messages, hawkeye_job_detail = _execute_plugin_sandbox(
                plugin, hosts, params
            )

            new_hawkeye_list = []
            with transaction.atomic():
                for ele in hawkeye_messages:
                    new_message = ele["message"]
                    new_message_obj = Hawkeye.objects.filter(
                        message=new_message
                    ).first()
                    if new_message_obj:
                        continue
                    ele["dept_belong_id"] = dept_belong_id
                    new_hawkeye_list.append(Hawkeye(**ele))

                Hawkeye.objects.bulk_create(new_hawkeye_list)
                HawkeyeJob.objects.filter(id=job_id).update(detail=hawkeye_job_detail)

            # 发送告警通知
            try:
                job_obj = HawkeyeJob.objects.get(id=job_id)
                if job_obj.alert_config:
                    for host_obj in hosts:
                        for ele in hawkeye_messages:
                            send_alert(
                                job=job_obj,
                                host=host_obj,
                                message=ele.get("message", ""),
                                title=ele.get("title"),
                            )
            except Exception:
                pass

        self.remove_job(job_id)
        self.scheduler.add_job(_execute, trigger=CronTrigger(**parse_cron), id=job_id, replace_existing=True)

    def remove_job(self, job_id: str):
        """移除指定任务"""
        if self.get_job(job_id):
            self.scheduler.remove_job(job_id)


def _execute_plugin_sandbox(plugin_path, hosts, params):
    """
    在子进程中沙箱执行插件脚本，通过 stdin/stdout 传递数据

    Args:
        plugin_path: 插件脚本文件路径
        hosts: 主机列表（QuerySet）
        params: 参数列表

    Returns:
        tuple: (hawkeye_messages, hawkeye_job_detail)
    """
    # 准备输入数据
    hosts_data = []
    for h in hosts:
        hosts_data.append({
            "id": str(h.id),
            "address": h.address,
            "port": h.port or 22,
            "username": h.username,
            "password": h.get_password(),
            "os": h.os,
            "pkey": h.pkey,
            "pkey_passwd": h.get_pkey_passwd(),
            "vtype": h.vtype,
        })

    input_data = json.dumps({
        "hosts": hosts_data,
        "params": params or [],
    })

    # 生成沙箱执行包装脚本
    wrapper_code = _generate_sandbox_wrapper(plugin_path)

    try:
        with tempfile.NamedTemporaryFile(
            mode="w", suffix=".py", delete=False, encoding="utf-8"
        ) as f:
            f.write(wrapper_code)
            wrapper_path = f.name

        result = subprocess.run(
            [sys.executable, wrapper_path],
            input=input_data,
            capture_output=True,
            text=True,
            timeout=PLUGIN_TIMEOUT,
            cwd=str(Path(plugin_path).parent),
        )

        if result.returncode != 0:
            error_msg = result.stderr[:500] if result.stderr else "未知错误"
            return [{"message": f"插件执行失败(退出码{result.returncode}): {error_msg}"}], error_msg

        output = json.loads(result.stdout)
        return output.get("messages", []), output.get("detail", "")

    except subprocess.TimeoutExpired:
        return [{"message": f"插件执行超时({PLUGIN_TIMEOUT}秒)"}], "执行超时"
    except json.JSONDecodeError as e:
        return [{"message": f"插件输出解析失败: {str(e)}"}], ""
    except Exception as e:
        return [{"message": f"插件执行异常: {str(e)}"}], ""
    finally:
        try:
            os.unlink(wrapper_path)
        except Exception:
            pass


def _generate_sandbox_wrapper(plugin_path):
    """生成沙箱执行包装脚本"""
    return f'''
import sys
import json
import importlib.util

# 读取输入
input_data = json.loads(sys.stdin.read())
hosts = input_data["hosts"]
params = input_data["params"]

# 动态加载插件
spec = importlib.util.spec_from_file_location("plugin_module", r"{plugin_path}")
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)

# 执行插件 main 函数
result = module.main(hosts, params)

# 输出结果
if isinstance(result, tuple) and len(result) == 2:
    messages, detail = result
else:
    messages = result if isinstance(result, list) else []
    detail = ""

output = {{"messages": messages, "detail": detail}}
print(json.dumps(output, ensure_ascii=False, default=str))
'''


def import_module_from_path(file_path: str):
    # 转换为 Path 对象处理路径
    script_path = Path(file_path).resolve()  # 确保绝对路径
    if not script_path.exists():
        raise FileNotFoundError(f"脚本不存在: {script_path}")

    # 生成唯一模块名（避免与现有模块冲突）
    module_name = f"dynamic_module_{script_path.stem}"

    # 创建模块规格
    spec = importlib.util.spec_from_file_location(
        name=module_name, location=str(script_path)
    )
    if spec is None:
        raise ImportError(f"无法为 {script_path} 创建模块规格")

    # 创建并加载模块
    module = importlib.util.module_from_spec(spec)
    sys.modules[module_name] = module  # 注册到模块系统
    spec.loader.exec_module(module)  # 执行模块代码

    return module
