# -*- coding: utf-8 -*-

from django.db import models
from core.models import CoreModel, table_prefix
from django.db.models import UniqueConstraint
from django.utils import timezone
from django.utils.translation import gettext_lazy as _
from datetime import timedelta

class JobExecutionManager(models.Manager):
    def delete_old_job_executions(self, max_age: int):
        """
        Delete old job executions from the database.

        :param max_age: The maximum age (in seconds). Executions that are older
        than this will be deleted.
        """
        self.filter(run_time__lte=timezone.now() -
                    timedelta(seconds=max_age)).delete()


class JobExecution(CoreModel):

    job = models.ForeignKey(
        to="tms.Job",
        on_delete=models.CASCADE,
        verbose_name="所属任务",
        help_text="所属任务",
    )
    name = models.CharField(
        null=True,
        blank=True,
        max_length=64,
        verbose_name="执行名称"
    )

    run_time = models.DateTimeField(
        db_index=True,
        verbose_name="开始时间",
        help_text="开始时间",
    )

    finished = models.DateTimeField(
        db_index=True,
        default=None,
        null=True,
        verbose_name="结束时间",
        help_text="结束时间",
    )

    detail = models.TextField(
        null=True,
        blank=True,
        verbose_name="详细日志",
        help_text="详细日志"
    )

    objects = JobExecutionManager()

    def __str__(self):
        return f"{self.id}: job '{self.job_id}' ({self.status})"

    class Meta:
        db_table = table_prefix + "tms_job_executions"
        verbose_name = '执行管理'
        ordering = ("-run_time",)
        constraints = [
            UniqueConstraint(
                fields=["job_id", "run_time"], name="unique_job_executions"
            )
        ]