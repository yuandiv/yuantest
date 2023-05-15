import request from '@/utils/request'

// 查询接口列表
export function listLinking(query) {
  return request({
    url: '/pts/linking/',
    method: 'get',
    params: query
  })
}

// 查询接口详细
export function getLinking(id) {
  return request({
    url: `/pts/linking/${id}/`,
    method: 'get'
  })
}

// 查询接口详细历史
export function getHistory(id) {
  return request({
    url: `/pts/linking/${id}/history/`,
    method: 'get',
  })
}

// 新增接口
export function addLinking(data) {
  return request({
    url: '/pts/linking/',
    method: 'post',
    data: data
  })
}

// 修改接口
export function updateLinking(data) {
  return request({
    url: `/pts/linking/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除接口
export function delLinking(id) {
  return request({
    url: `/pts/linking/${id}/`,
    method: 'delete'
  })
}

// 查询字段下拉树结构
export function treeselect(query) {
  return request({
    url: `/pts/linking/treeselect`,
    method: 'get',
    params: query
  })
}