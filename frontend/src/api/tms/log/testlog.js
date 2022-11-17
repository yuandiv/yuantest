import request from '@/utils/request'

// 查询用例日志列表
export function listTestLog(query) {
  return request({
    url: '/tms/testlog/',
    method: 'get',
    params: query
  })
}

// 删除执行日志
export function delTestLog(id) {
  return request({
    url: `/tms/testlog/${id}/`,
    method: 'delete'
  })
}

// 批量删除执行日志
export function multipleDelTestLog(data) {
  return request({
    url: `/tms/testlog/multiple_delete/`,
    method: 'delete',
    data: data
  })
}