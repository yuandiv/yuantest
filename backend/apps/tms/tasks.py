from datetime import datetime
from application.celery import app
from apps.tms.job.utils.core_result import *
from apps.tms.job.utils.runner import Runner
from apps.tms.models import Job
import time

@app.task
def run_job(x):
    # job = Runner(data)
    # job.update_job(status=Status.RUNNING, percentage=0,
    #                     run_time=datetime.now(), finished=None)
    # if (job.job.type == '1'):
    #     job.init_testlog()()
    # else:
    #     job.init_autotest()
    time.sleep(5)
    return x