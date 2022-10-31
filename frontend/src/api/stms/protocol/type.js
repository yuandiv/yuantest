import request from '@/utils/request'

// 查询字典类型列表
export function listType(query) {
  return request({
    url: '/stms/protocol/type/',
    method: 'get',
    params: query
  })
}

// 查询字典类型详细
export function getType(id) {
  return request({
    url: `/stms/protocol/type/${id}/`,
    method: 'get'
  })
}

// 新增字典类型
export function addType(data) {
  return request({
    url: '/stms/protocol/type/',
    method: 'post',
    data: data
  })
}

// 修改字典类型
export function updateType(data) {
  return request({
    url: `/stms/protocol/type/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除字典类型
export function delType(id) {
  return request({
    url: `/stms/protocol/type/${id}/`,
    method: 'delete'
  })
}

// 刷新字典缓存
export function refreshCache() {
  return request({
    url: '/stms/protocol/type/refreshCache',
    method: 'delete'
  })
}

// 获取字典选择框列表
export function optionselect() {
  return request({
    url: '/stms/protocol/type/optionselect',
    method: 'get'
  })
}

// 查询字段下拉树结构
export function treeselect() {
  return request({
    url: '/stms/protocol/type/treeselect',
    method: 'get'
  })
}