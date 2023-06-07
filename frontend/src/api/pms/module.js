import request from '@/utils/request'

// 查询模块信息列表
export function listModule(query) {
  return request({
    url: '/pms/module/',
    method: 'get',
    params: query
  })
}

// 查询模块信息详细
export function getModule(id) {
  return request({
    url: `/pms/module/${id}/`,
    method: 'get'
  })
}

// 查询模块详细历史
export function getHistory(id) {
  return request({
    url: `/pms/module/${id}/history/`,
    method: 'get',
  })
}

// 新增模块信息
export function addModule(data) {
  return request({
    url: '/pms/module/',
    method: 'post',
    data: data
  })
}

// 修改模块信息
export function updateModule(data) {
  return request({
    url: `/pms/module/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除模块信息
export function delModule(id) {
  return request({
    url: `/pms/module/${id}/`,
    method: 'delete'
  })
}

// 查询模块前缀
export function prefix(query) {
  return request({
    url: `/pms/module/prefix/`,
    method: 'get',
    params: query
  })
}

// 查询模块下拉树结构
export function treeselect(query) {
  return request({
    url: '/pms/module/treeselect/',
    method: 'get',
    params: query
  })
}