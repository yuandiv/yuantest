import request from '@/utils/request'

// 查询接口列表
export function listPostfix(query) {
  return request({
    url: '/sms/postfix/',
    method: 'get',
    params: query
  })
}

// 查询接口详细
export function getPostfix(id) {
  return request({
    url: `/sms/postfix/${id}/`,
    method: 'get'
  })
}

// 查询接口详细历史
export function getHistory(id) {
  return request({
    url: `/sms/postfix/${id}/history/`,
    method: 'get',
  })
}

// 新增接口
export function addPostfix(data) {
  return request({
    url: '/sms/postfix/',
    method: 'post',
    data: data
  })
}

// 修改接口
export function updatePostfix(data) {
  return request({
    url: `/sms/postfix/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除接口
export function delPostfix(id) {
  return request({
    url: `/sms/postfix/${id}/`,
    method: 'delete'
  })
}

// 查询字段下拉树结构
export function treeselect(query) {
  return request({
    url: `/sms/postfix/treeselect`,
    method: 'get',
    params: query
  })
}