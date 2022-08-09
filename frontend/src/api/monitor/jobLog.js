import request from '@/utils/request'

// 查询执行日志列表
export function listJobLog(query) {
  return request({
    url: '/monitor/jobLog/list',
    method: 'get',
    params: query
  })
}

// 删除执行日志
export function delJobLog(id) {
  return request({
    url: '/monitor/jobLog/' + id,
    method: 'delete'
  })
}

// 清空执行日志
export function cleanJobLog() {
  return request({
    url: '/monitor/jobLog/clean',
    method: 'delete'
  })
}
