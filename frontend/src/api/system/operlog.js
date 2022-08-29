import request from '@/utils/request'
export const urlPrefix = '/system/operlog/'

// 查询操作日志列表
export function list(query) {
  return request({
    url: urlPrefix,
    method: 'get',
    params: query
  })
}

// 删除操作日志
export function delOperlog(id) {
  return request({
    url: urlPrefix + id +'/',
    method: 'delete'
  })
}

// 清空操作日志
export function cleanOperlog() {
  return request({
    url: urlPrefix + 'clean/',
    method: 'delete'
  })
}
