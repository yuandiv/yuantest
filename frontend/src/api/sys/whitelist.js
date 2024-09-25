import request from '@/utils/request'
export const urlPrefix = '/sys/whitelist/'

// 查询白名单列表
export function listWhitelist(query) {
  return request({
    url: urlPrefix,
    method: 'get',
    params: query
  })
}

// 查询白名单详细
export function getWhitelist(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'get'
  })
}

// 新增白名单
export function addWhitelist(data) {
  return request({
    url: urlPrefix,
    method: 'post',
    data: data
  })
}

// 修改白名单
export function updateWhitelist(data) {
  return request({
    url: urlPrefix + data.id + '/',
    method: 'put',
    data: data
  })
}

// 删除白名单
export function delWhitelist(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'delete'
  })
}
