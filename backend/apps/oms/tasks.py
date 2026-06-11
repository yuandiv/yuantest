from apps.oms.hawkeye.services.scheduler import CronJobManager
from apps.oms.hawkeye.models import HawkeyeJob

_manager = None


def get_manager():
    global _manager
    if _manager is None:
        _manager = CronJobManager()
    return _manager


def start(job_id, dept_belong_id):
    """开始执行"""
    job = HawkeyeJob.objects.get(id=job_id)

    get_manager().add_job(
        job_id,
        plugin=job.plugin.file.path,
        hosts=job.hosts.all(),
        params=job.params,
        cron=job.cron,
        dept_belong_id=dept_belong_id,
    )


def stop(job_id):
    """停止执行"""
    get_manager().remove_job(job_id)
