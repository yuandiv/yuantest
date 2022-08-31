import request from '@/utils/request'

// 查询用例日志列表
export function listTestLog(query) {
  return request({
    url: '/pfms/testlog/',
    method: 'get',
    params: query
  })
}