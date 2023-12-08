import ast
from .utils.formatter import *
from .utils.generater import *
from .utils.jsonmgr import *
from application.celery import app


@app.task
def run_task(func_name, func_params, strin, user_id):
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
