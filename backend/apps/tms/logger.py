import os
from logging import StreamHandler
from celery import current_task
from celery.signals import task_prerun, task_postrun


class CeleryTaskLoggerHandler(StreamHandler):

    def __init__(self, *args, **kwargs):
        self.task_id_fd_mapper = {}
        super().__init__(*args, **kwargs)
        task_prerun.connect(self.on_task_prerun)
        task_postrun.connect(self.on_task_postrun)

    @staticmethod
    def get_current_task_id():
        if current_task:
            return current_task.request.root_id
        else:
            return None

    def on_task_prerun(self, task_id=None, task=None, *args, **kwargs):
        # 这里是根据task_id 定义每个任务的日志文件存放
        log_path = os.path.join('logs/', f"{task_id}.log")
        self.task_id_fd_mapper[task_id] = open(log_path, 'a')

    def on_task_postrun(self, task_id=None, task=None, retval=None, state=None, *args, **kwargs):
        f = self.task_id_fd_mapper.pop(task_id, None)
        if f and not f.closed:
            f.close()
        self.task_id_fd_mapper.pop(task_id, None)

    def after_task_publish(self, sender, body, **kwargs):
        pass

    def emit(self, record):
        task_id = self.get_current_task_id()
        if not task_id:
            return
        try:
            f = self.task_id_fd_mapper.get(task_id)
            self.write_task_log(f, record)
            self.flush()
        except Exception:
            self.handleError(record)

    def write_task_log(self, f, record):
        if not f:
            raise ValueError('Not found thread task file')
        msg = self.format(record)
        f.write(msg)
        f.flush()

    def flush(self):
        for f in self.task_id_fd_mapper.values():
            f.flush()
