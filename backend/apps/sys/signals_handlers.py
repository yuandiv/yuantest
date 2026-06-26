# -*- coding: utf-8 -*-

from django.db.models.signals import post_save
from django.dispatch import receiver

from apps.tms.bug.models import Bug
from apps.tms.job.models import Job
from apps.pms.requirement.models import Requirement
from .notification_triggers import create_notification


# ========== 缺陷通知 ==========

@receiver(post_save, sender=Bug)
def handle_bug_notification(sender, instance, created, **kwargs):
    """缺陷创建或状态变更时发送通知"""
    try:
        bug = instance

        if created:
            # 新建缺陷：通知测试接口人和开发接口人
            title = f"新建缺陷: {bug.name}"
            content = f"缺陷编号 {bug.number} 已创建，请关注处理。"
            if bug.towner:
                create_notification(
                    user=bug.towner,
                    title=title,
                    content=content,
                    type="warning",
                    link="/tms/bug",
                )
            if bug.downer and bug.downer != bug.towner:
                create_notification(
                    user=bug.downer,
                    title=title,
                    content=content,
                    type="warning",
                    link="/tms/bug",
                )
        else:
            # 状态变更：通知测试接口人和开发接口人
            original = Bug.objects.filter(id=bug.id).first()
            if original and original.status != bug.status:
                title = f"缺陷状态变更: {bug.name}"
                content = f"缺陷编号 {bug.number} 状态已变更，当前状态: {bug.status}。"
                if bug.towner:
                    create_notification(
                        user=bug.towner,
                        title=title,
                        content=content,
                        type="warning",
                        link="/tms/bug",
                    )
                if bug.downer and bug.downer != bug.towner:
                    create_notification(
                        user=bug.downer,
                        title=title,
                        content=content,
                        type="warning",
                        link="/tms/bug",
                    )
    except Exception as e:
        logger.warning(f"缺陷通知发送失败（不影响主流程）: {e}")


# ========== 任务通知 ==========

@receiver(post_save, sender=Job)
def handle_job_notification(sender, instance, created, **kwargs):
    """任务状态变更时发送通知"""
    try:
        job = instance

        if not created:
            original = Job.objects.filter(id=job.id).first()
            if original and original.status != job.status:
                title = f"任务状态变更: {job.name}"
                content = f"任务「{job.name}」状态已变更为 {job.status}。"
                if job.owner:
                    create_notification(
                        user=job.owner,
                        title=title,
                        content=content,
                        type="message",
                        link="/tms/job",
                    )
    except Exception as e:
        logger.warning(f"任务通知发送失败（不影响主流程）: {e}")


# ========== 需求通知 ==========

@receiver(post_save, sender=Requirement)
def handle_requirement_notification(sender, instance, created, **kwargs):
    """需求创建或状态变更时发送通知"""
    try:
        req = instance

        if created:
            # 新建需求：通知负责人
            title = f"新建需求: {req.name}"
            content = f"需求「{req.name}」已创建，请关注。"
            if req.owner:
                create_notification(
                    user=req.owner,
                    title=title,
                    content=content,
                    type="message",
                    link="/pms/requirement",
                )
        else:
            # 状态变更：通知负责人和评审人
            original = Requirement.objects.filter(id=req.id).first()
            if original and original.status != req.status:
                title = f"需求状态变更: {req.name}"
                content = f"需求「{req.name}」状态已变更为 {req.status}。"
                if req.owner:
                    create_notification(
                        user=req.owner,
                        title=title,
                        content=content,
                        type="message",
                        link="/pms/requirement",
                    )
                # 通知评审人
                for reviewer in req.reviewers.all():
                    if reviewer != req.owner:
                        create_notification(
                            user=reviewer,
                            title=title,
                            content=content,
                            type="message",
                            link="/pms/requirement",
                        )
    except Exception as e:
        logger.warning(f"需求通知发送失败（不影响主流程）: {e}")
