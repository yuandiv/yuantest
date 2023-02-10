import request from '@/utils/request'

// 查询操作日志列表
export function listOperlog(query) {
  return request({
    url: '/sys/operlog/',
    method: 'get',
    params: query
  })
}

// 删除操作日志
export function delOperlog(id) {
  return request({
    url: `/sys/operlog/${id}/`,
    method: 'delete'
  })
}

// 清空操作日志
export function cleanOperlog() {
  return request({
    url: '/sys/operlog/clean/',
    method: 'delete'
  })
}
