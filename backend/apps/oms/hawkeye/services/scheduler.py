from apscheduler.schedulers.blocking import BlockingScheduler
from apscheduler.triggers.cron import CronTrigger
import subprocess
import threading
import time

class CronJobManager:
    def __init__(self):
        self.scheduler = BlockingScheduler()
        self._running = False
        self._scheduler_thread = None

    def _parse_cron(self, cron_expression: str) -> dict:
        """解析 Cron 表达式为 APScheduler 参数"""
        fields = cron_expression.strip().split()
        field_count = len(fields)
        
        # 验证字段数量
        if field_count not in (5, 6, 7):
            raise ValueError(f"Invalid cron format: {cron_expression} (expected 5-7 fields, got {field_count})")

        # 字段映射关系（顺序：秒 分 时 日 月 周几 年）
        components = {
            'second': '0',  # 默认秒为 0（兼容5字段标准cron）
            'minute': '*',
            'hour': '*',
            'day': '*',
            'month': '*',
            'day_of_week': '*',
            'year': '*'
        }

        # 根据字段数量动态映射
        if field_count == 7:
            components.update({
                'second': fields[0],
                'minute': fields[1],
                'hour': fields[2],
                'day': fields[3],
                'month': fields[4],
                'day_of_week': fields[5],
                'year': fields[6]
            })
        elif field_count == 6:
            components.update({
                'second': fields[0],
                'minute': fields[1],
                'hour': fields[2],
                'day': fields[3],
                'month': fields[4],
                'day_of_week': fields[5]
            })
        else:  # 5字段标准格式
            components.update({
                'minute': fields[0],
                'hour': fields[1],
                'day': fields[2],
                'month': fields[3],
                'day_of_week': fields[4]
            })

        return components

    def add_job(self, job_id: str, script_path: str, args: list, cron_expression: str):
        """添加/更新定时任务"""
        # 解析 Cron 表达式
        cron_params = self._parse_cron(cron_expression)

        # 定义执行函数
        def _execute():
            print('111')
            # result = subprocess.run(
            #     ["python3", script_path] + args,
            #     capture_output=True,
            #     text=True
            # )
            # print(f"[{time.ctime()}] Job {job_id} executed")
            # if result.stdout: print(f"STDOUT: {result.stdout}")
            # if result.stderr: print(f"STDERR: {result.stderr}")

        # 移除旧任务（如果存在）
        # self.remove_job(job_id)

        # 创建并添加新任务
        self.scheduler.add_job(
            _execute,
            trigger=CronTrigger(**cron_params),
            id=job_id
        )

    def remove_job(self, job_id: str):
        """移除指定任务"""
        if self.scheduler.get_job(job_id):
            self.scheduler.remove_job(job_id)
            print(f"Job {job_id} removed")

    def start(self):
        """启动调度器（非阻塞模式）"""
        if not self._running:
            self._running = True
            self._scheduler_thread = threading.Thread(
                target=self.scheduler.start,
                daemon=True
            )
            self._scheduler_thread.start()
            self.scheduler.start()
            print("Cron scheduler started")

    def stop(self):
        """停止调度器"""
        if self._running:
            self.scheduler.shutdown(wait=False)
            self._running = False
            print("Cron scheduler stopped")