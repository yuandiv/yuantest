from .models import HawkeyeJob
from .services.scheduler import CronJobManager
from django.dispatch import receiver
from django.db.models.signals import post_save, post_delete

_job_manager = None


def get_job_manager():
    global _job_manager
    if _job_manager is None:
        _job_manager = CronJobManager()
    return _job_manager


@receiver(post_save, sender=HawkeyeJob)
def update_job(sender, instance, **kwargs):
    manager = get_job_manager()
    if instance.status == '0':
        manager.add_job(
            str(instance.id),
            plugin=instance.plugin.file.path,
            hosts=instance.hosts.all(),
            params=instance.params,
            cron=instance.cron,
            dept_belong_id=instance.dept_belong_id,
        )
    else:
        manager.remove_job(str(instance.id))


@receiver(post_delete, sender=HawkeyeJob)
def delete_job(sender, instance, **kwargs):
    manager = get_job_manager()
    manager.remove_job(str(instance.id))
