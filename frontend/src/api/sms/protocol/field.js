import request from '@/utils/request'

// 查询协议字段列表
export function listField(query) {
  return request({
    url: '/sms/protocol/field/',
    method: 'get',
    params: query
  })
}

// 查询协议字段详细
export function getField(id) {
  return request({
    url: `/sms/protocol/field/${id}/`,
    method: 'get'
  })
}

// 查询协议字段详细历史
export function getHistory(id) {
  return request({
    url: `/sms/protocol/field/${id}/history/`,
    method: 'get',
  })
}

// 根据字典类型查询协议字段信息
export function getFields(protocol) {
  return request({
    url: `/sms/protocol/field/?protocol=${protocol}`,
    method: 'get'
  })
}

// 新增协议字段
export function addField(data) {
  return request({
    url: '/sms/protocol/field/',
    method: 'post',
    data: data
  })
}

// 修改协议字段
export function updateField(data) {
  return request({
    url: `/sms/protocol/field/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除协议字段
export function delField(id) {
  return request({
    url: `/sms/protocol/field/${id}/`,
    method: 'delete'
  })
}
