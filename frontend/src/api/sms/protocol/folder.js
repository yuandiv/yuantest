import request from '@/utils/request'

// 查询协议文件夹列表
export function listProtocolFolder(query) {
  return request({
    url: '/sms/protocol/folder/',
    method: 'get',
    params: query
  })
}

// 查询协议文件夹详细
export function getProtocolFolder(id) {
  return request({
    url: `/sms/protocol/folder/${id}/`,
    method: 'get'
  })
}

// 新增协议文件夹
export function addProtocolFolder(data) {
  return request({
    url: '/sms/protocol/folder/',
    method: 'post',
    data: data
  })
}

// 修改协议文件夹
export function updateProtocolFolder(data) {
  return request({
    url: `/sms/protocol/folder/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除协议文件夹
export function delProtocolFolder(id) {
  return request({
    url: `/sms/protocol/folder/${id}/`,
    method: 'delete'
  })
}

// 查询字段下拉树结构
export function treeselect(query) {
  return request({
    url: `/sms/protocol/folder/treeselect`,
    method: 'get',
    params: query
  })
}