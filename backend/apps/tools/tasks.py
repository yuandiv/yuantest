import ast
from apps.tms.job.utils.core_result import *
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
