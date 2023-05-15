import request from '@/utils/request'

// 查询接口列表
export function listParsing(query) {
  return request({
    url: '/pts/parsing/',
    method: 'get',
    params: query
  })
}

// 查询接口详细
export function getParsing(id) {
  return request({
    url: `/pts/parsing/${id}/`,
    method: 'get'
  })
}

// 查询接口详细历史
export function getHistory(id) {
  return request({
    url: `/pts/parsing/${id}/history/`,
    method: 'get',
  })
}

// 新增接口
export function addParsing(data) {
  return request({
    url: '/pts/parsing/',
    method: 'post',
    data: data
  })
}

// 修改接口
export function updateParsing(data) {
  return request({
    url: `/pts/parsing/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除接口
export function delParsing(id) {
  return request({
    url: `/pts/parsing/${id}/`,
    method: 'delete'
  })
}

// 查询字段下拉树结构
export function treeselect(query) {
  return request({
    url: `/pts/parsing/treeselect`,
    method: 'get',
    params: query
  })
}