import request from '@/utils/request'

// 查询报文类型列表
export function listPacketType(query) {
  return request({
    url: '/sms/packet/type/',
    method: 'get',
    params: query
  })
}

// 查询报文类型详细
export function getPacketType(id) {
  return request({
    url: `/sms/packet/type/${id}/`,
    method: 'get'
  })
}

// 查询报文类型详细历史
export function getHistory(id) {
  return request({
    url: `/sms/packet/type/${id}/history/`,
    method: 'get',
  })
}

// 新增报文类型
export function addPacketType(data) {
  return request({
    url: '/sms/packet/type/',
    method: 'post',
    data: data
  })
}

// 修改报文类型
export function updatePacketType(data) {
  return request({
    url: `/sms/packet/type/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除报文类型
export function delPacketType(id) {
  return request({
    url: `/sms/packet/type/${id}/`,
    method: 'delete'
  })
}

// 获取报文树型节点数据
export function treeselect(query) {
  return request({
    url: '/sms/packet/type/treeselect/',
    method: 'get',
    params: query
  })
}