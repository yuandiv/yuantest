
from apps.oms.hawkeye.services.scheduler import CronJobManager
from apps.oms.hawkeye.models import HawkeyeJob

def start(job_id):
    """任务执行"""
    hawkeye_job = HawkeyeJob.objects.get(id=job_id)
    job = CronJobManager()
    job.add_job(job_id,hawkeye_job.plugin.file.path,args=hawkeye_job.params,cron_expression=hawkeye_job.cron)
    job.start()


def stop(job_id):
    """停止执行"""
    CronJobManager().remove_job()
