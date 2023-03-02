import request from '@/utils/request'

// 查询协议类型列表
export function listProtocol(query) {
  return request({
    url: '/sms/protocol/',
    method: 'get',
    params: query
  })
}

// 查询协议类型详细
export function getProtocol(id) {
  return request({
    url: `/sms/protocol/${id}/`,
    method: 'get'
  })
}

// 查询协议类型详细历史
export function getHistory(id) {
  return request({
    url: `/sms/protocol/${id}/history/`,
    method: 'get',
  })
}

// 新增协议类型
export function addProtocol(data) {
  return request({
    url: '/sms/protocol/',
    method: 'post',
    data: data
  })
}

// 修改协议类型
export function updateProtocol(data) {
  return request({
    url: `/sms/protocol/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除协议类型
export function delProtocol(id) {
  return request({
    url: `/sms/protocol/${id}/`,
    method: 'delete'
  })
}

// 查询字段下拉树结构
export function treeselect(query) {
  return request({
    url: `/sms/protocol/treeselect`,
    method: 'get',
    params: query
  })
}