from .db import *
import traceback


def execute_testcase_wrapper(testcase_func):
    """ Decorator to handle errors and update task status appropriately. """
    def wrapper(*args, **kwargs):
        try:
            return testcase_func(*args, **kwargs)
        except Exception as e:
            testcase = kwargs.get('testcase', None)
            if testcase:
                update_execution_case(
                    testcase[0], status=Status.BLOCK.value, detail=traceback.format_exc(), finished=datetime.now())
            raise  # Re-raise exception after handling
    return wrapper


def handle_execute_commnad_remotely(func):
    """ 装饰器用于执行远程命令并捕捉异常 """
    def wrapper(*args, **kwargs):
        try:
            return func(*args, **kwargs)
        except Exception as e:
            # 可以根据实际需求记录日志或者更新测试结果状态等
            print(f"Error during remote execution: {str(e)}")
            return None
    return wrapper
