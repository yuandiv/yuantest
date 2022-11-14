import request from '@/utils/request'

// 查询执行日志列表
export function listJobLog(query) {
  return request({
    url: '/tms/joblog/',
    method: 'get',
    params: query
  })
}

// 删除执行日志
export function delJobLog(id) {
  return request({
    url: `/tms/joblog/${id}/`,
    method: 'delete'
  })
}

// 批量删除执行日志
export function multipleDelJobLog(data) {
  return request({
    url: `/tms/joblog/multiple_delete/`,
    method: 'delete',
    data: data
  })
}

// 清空执行日志
export function cleanJobLog() {
  return request({
    url: '/tms/joblog/clean',
    method: 'delete'
  })
}
