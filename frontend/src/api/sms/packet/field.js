import request from '@/utils/request'

// 查询报文字段列表
export function listPacketField(query) {
  return request({
    url: '/sms/packet/field/',
    method: 'get',
    params: query
  })
}

// 查询报文字段详细
export function getPacketField(id) {
  return request({
    url: `/sms/packet/field/${id}/`,
    method: 'get'
  })
}

// 查询报文字段详细历史
export function getHistory(id) {
  return request({
    url: `/sms/packet/field/${id}/history/`,
    method: 'get',
  })
}

// 新增报文字段
export function addPacketField(data) {
  return request({
    url: '/sms/packet/field/',
    method: 'post',
    data: data
  })
}

// 修改报文字段
export function updatePacketField(data) {
  return request({
    url: `/sms/packet/field/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除报文字段
export function delPacketField(id) {
  return request({
    url: `/sms/packet/field/${id}/`,
    method: 'delete'
  })
}

// 查询字段下拉树结构
export function treeselect(query) {
  return request({
    url: `/sms/packet/field/treeselect`,
    method: 'get',
    params: query
  })
}