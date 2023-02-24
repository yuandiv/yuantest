import request from '@/utils/request'

// 查询协议类型列表
export function listType(query) {
  return request({
    url: '/sms/protocol/type/',
    method: 'get',
    params: query
  })
}

// 查询协议类型详细
export function getType(id) {
  return request({
    url: `/sms/protocol/type/${id}/`,
    method: 'get'
  })
}

// 查询协议类型详细历史
export function getHistory(id) {
  return request({
    url: `/sms/protocol/test/${id}/history/`,
    method: 'get',
  })
}

// 新增协议类型
export function addType(data) {
  return request({
    url: '/sms/protocol/type/',
    method: 'post',
    data: data
  })
}

// 修改协议类型
export function updateType(data) {
  return request({
    url: `/sms/protocol/type/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除协议类型
export function delType(id) {
  return request({
    url: `/sms/protocol/type/${id}/`,
    method: 'delete'
  })
}

// 查询字段下拉树结构
export function treeselect(query) {
  return request({
    url: `/sms/protocol/type/treeselect`,
    method: 'get',
    params: query
  })
}