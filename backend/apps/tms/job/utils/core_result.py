class Status:
    NORUN = '0'  # 未执行
    INIT = '1'  # 初始化
    RUNNING = '2'  # 执行中
    SUCCESS = '3'  # 执行成功
    FAILED = '4'  # 执行失败
    BLOCK = '5'  # 执行阻塞
    PAUSED = '6'  # 暂停执行
    STOPPED = '7'  # 停止执行


class Result:
    SUCCESS = '0'  # 结果成功
    FAILED = '1'  # 结果失败
    BLOCK = '2'  # 结果阻塞
    IGNORE = '3'  # 结果忽略
