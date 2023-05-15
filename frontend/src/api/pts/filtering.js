import request from '@/utils/request'

// 查询接口列表
export function listFiltering(query) {
  return request({
    url: '/pts/filtering/',
    method: 'get',
    params: query
  })
}

// 查询接口详细
export function getFiltering(id) {
  return request({
    url: `/pts/filtering/${id}/`,
    method: 'get'
  })
}

// 查询接口详细历史
export function getHistory(id) {
  return request({
    url: `/pts/filtering/${id}/history/`,
    method: 'get',
  })
}

// 新增接口
export function addFiltering(data) {
  return request({
    url: '/pts/filtering/',
    method: 'post',
    data: data
  })
}

// 修改接口
export function updateFiltering(data) {
  return request({
    url: `/pts/filtering/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除接口
export function delFiltering(id) {
  return request({
    url: `/pts/filtering/${id}/`,
    method: 'delete'
  })
}

// 查询字段下拉树结构
export function treeselect(query) {
  return request({
    url: `/pts/filtering/treeselect`,
    method: 'get',
    params: query
  })
}