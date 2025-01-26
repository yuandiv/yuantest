from apscheduler.schedulers.background import BackgroundScheduler
from apscheduler.triggers.cron import CronTrigger
import subprocess
import datetime
import sys
import importlib.util
from pathlib import Path


class CronJobManager:
    def __init__(self):
        self.scheduler = BackgroundScheduler()
        self.scheduler.start()
        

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

    def add_job(self, job_id: str, plugin: str, params: list, cron: str):
        """添加/更新定时任务"""
        parse_cron = self._parse_cron(cron)

        def _execute():
            module = import_module_from_path(plugin)
            rs = module.main()
            print(rs)
            # try:
            #     result = subprocess.run(
            #         [sys.executable, plugin, *params],
            #         capture_output = True, # 自动捕获子进程的标准输出(stdout)和标准错误(stderr)
            #         check=True, # 检查退出码，执行失败，程序将不再继续执行                    
            #         text=True, # 自动将字节流解码为字符串
            #         encoding="utf-8", # 显式指定编码（覆盖默认编码）
            #         errors="ignore",  # 处理解码错误             
            #         timeout=60                         
            #     )
            # except subprocess.CalledProcessError as e:
            #     timestamp = datetime.datetime.now().isoformat(sep=' ', timespec='seconds')
            #     print(f"[{timestamp}] Job {job_id} failed (Exit {e.returncode})")
            #     # 使用分隔线提升日志可读性
            #     if e.stdout:
            #         print(f"\n─── STDOUT ───\n{e.stdout.strip()}\n──────────────")
            #     if e.stderr:
            #         print(f"\n─── STDERR ───\n{e.stderr.strip()}\n──────────────")
            # except subprocess.TimeoutExpired as e:
            #     timestamp = datetime.datetime.now().isoformat(sep=' ', timespec='seconds')
            #     print(f"[{timestamp}] Job {job_id} timed out after {e.timeout} seconds")
            #     if e.output:
            #         print(f"Partial output:\n{e.output.decode().strip()}")
            # else:
            #     timestamp = datetime.datetime.now().isoformat(sep=' ', timespec='seconds')
            #     print(f"[{timestamp}] Job {job_id} completed successfully")
            #     if result.stdout.strip():
            #         print(f"\n─── STDOUT ───\n{result.stdout.strip()}\n──────────────")
            
        self.remove_job(job_id)
        self.scheduler.add_job(_execute, trigger=CronTrigger(**parse_cron), id=job_id)
        
    def remove_job(self, job_id: str):
        """移除指定任务"""
        if self.get_job(job_id):
            self.scheduler.remove_job(job_id)
    
def import_module_from_path(file_path: str):
    # 转换为 Path 对象处理路径
    script_path = Path(file_path).resolve()  # 确保绝对路径
    if not script_path.exists():
        raise FileNotFoundError(f"脚本不存在: {script_path}")

    # 生成唯一模块名（避免与现有模块冲突）
    module_name = f"dynamic_module_{script_path.stem}"

    # 创建模块规格
    spec = importlib.util.spec_from_file_location(
        name=module_name,
        location=str(script_path)
    )
    if spec is None:
        raise ImportError(f"无法为 {script_path} 创建模块规格")

    # 创建并加载模块
    module = importlib.util.module_from_spec(spec)
    sys.modules[module_name] = module  # 注册到模块系统
    spec.loader.exec_module(module)    # 执行模块代码

    return module
