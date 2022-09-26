import request from '@/utils/request'
export const urlPrefix = '/ptms/module/'

// 查询模块信息列表
export function listModule(query) {
  return request({
    url: urlPrefix,
    method: 'get',
    params: query
  })
}

// 查询模块信息详细
export function getModule(id) {
  return request({
    url: `${urlPrefix}${id}/`,
    method: 'get'
  })
}

// 新增模块信息
export function addModule(data) {
  return request({
    url: urlPrefix,
    method: 'post',
    data: data
  })
}

// 修改模块信息
export function updateModule(data) {
  return request({
    url: `${urlPrefix}${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除模块信息
export function delModule(id) {
  return request({
    url: `${urlPrefix}${id}/`,
    method: 'delete'
  })
}

// 查询模块树结构
export function treeselect() {
  return request({
    url: `${urlPrefix}treeselect/`,
    method: 'get'
  })
}