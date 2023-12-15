import ast
import signal
import traceback
from time import sleep
from celery import signals, group
from datetime import datetime
from scapy.all import *
from application.celery import app
from apps.tms.job.utils.core_result import *
from apps.tools.models import AnalysisJob, AnalysisInfo
from apps.tools.analysis.utils.pcap_decode import *
from apps.tools.general.utils.formatter import *
from apps.tools.general.utils.generater import *
from apps.tools.general.utils.jsonmgr import *


def run_genenal_task(func_name, func_params, strin, user_id):
    try:
        strin = ast.literal_eval(strin)
    except:
        strin = strin
    if isinstance(strin, list):
        data = list(map(lambda x: eval(func_name)(x), strin))
        send_msg(func_name, user_id, str(data))
    elif isinstance(strin, str):
        eval(func_name)(strin, user_id, **func_params)
    else:
        raise Exception(f'输入{strin}格式错误，应为字符串或字符串数组')


def start(job_id):
    """任务执行"""
    update_job(job_id, status=Status.RUNNING.value, percentage=0,
               run_time=datetime.now(), finished=None)
    run_analysis_task.delay(job_id)


def stop(job_id):
    """停止执行"""
    update_job(job_id, status=Status.STOPPED.value, finished=datetime.now())
    app.control.revoke(job_id, terminate=True, signal=signal.SIGINT)


@app.task(ignore_result=True)
def run_analysis_task(job_id):
    try:
        analysis_job = AnalysisJob.objects.filter(id=job_id).first()
        analysis_files = analysis_job.analysis_file_set.all()
        for i, analysis_file in enumerate(analysis_files):
            run_analysis(job_id, analysis_file)
            percentage = (i + 1) / len(analysis_files) * 100
            update_job(job_id, percentage=percentage)
        # 所有任务完成后，更新任务状态和执行状态
        update_job(job_id, status=Status.SUCCESS.value,
                   finished=datetime.now())
    except Exception as e:
        # 如果出现错误，更新任务状态为BLOCK，并记录错误详情
        update_job(job_id, status=Status.BLOCK.value, percentage=100,
                   detail=traceback.format_exc(), finished=datetime.now())


@app.task(ignore_result=True)
def run_analysis(job_id, analysis_file: str, **kwargs):
    for i, p in enumerate(rdpcap(analysis_file.url)):
        data = PcapDecode().ether_decode(p)
        data['index'] = i + 1
        data['job_id'] = job_id
        init_packet_info(data)


@app.task(ignore_result=True)
def update_job(job_id: str, **kwargs):
    """更新任务"""
    return AnalysisJob.objects.filter(id=job_id).update(**kwargs)


@app.task(ignore_result=True)
def init_packet_info(data):
    AnalysisInfo.objects.create(**data)


@signals.task_postrun.connect
def task_postrun_handler(task_id=None, task=None, retval=None, state=None, *args, **kwargs):
    pass
