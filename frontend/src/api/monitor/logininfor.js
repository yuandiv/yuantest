import request from '@/utils/request'

// 查询登录日志列表
export function list(query) {
  return request({
    url: '/monitor/logininfor/',
    method: 'get',
    params: query
  })
}

// 删除登录日志
export function delLogininfor(id) {
  return request({
    url: `/monitor/logininfor/${id}`,
    method: 'delete'
  })
}

// 解锁用户登录状态
export function unlockLogininfor(username) {
  return request({
    url: `/monitor/logininfor/unlock/${username}`,
    method: 'get'
  })
}

// 清空登录日志
export function cleanLogininfor() {
  return request({
    url: '/monitor/logininfor/clean',
    method: 'delete'
  })
}
