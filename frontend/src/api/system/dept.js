import request from '@/utils/request'
export const urlPrefix = '/system/dept/'

// 查询部门列表
export function listDept(query) {
  return request({
    url: urlPrefix,
    method: 'get',
    params: query
  })
}

// 查询部门详细
export function getDept(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'get'
  })
}

// 查询部门下拉树结构
export function treeselect() {
  return request({
    url: urlPrefix + 'treeselect/',
    method: 'get'
  })
}

// 新增部门
export function addDept(data) {
  return request({
    url: urlPrefix,
    method: 'post',
    data: data
  })
}

// 修改部门
export function updateDept(data) {
  return request({
    url: urlPrefix + data.id + '/',
    method: 'put',
    data: data
  })
}

// 删除部门
export function delDept(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'delete'
  })
}