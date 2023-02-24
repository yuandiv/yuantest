import request from '@/utils/request'

// 查询版本信息列表
export function listVersion(query) {
  return request({
    url: '/pms/version/',
    method: 'get',
    params: query
  })
}

// 查询版本信息详细
export function getVersion(id) {
  return request({
    url: `/pms/version/${id}/`,
    method: 'get'
  })
}

// 查询版本信息历史
export function getHistory(id) {
  return request({
    url: `/pms/version/${id}/history/`,
    method: 'get',
  })
}

// 新增版本信息
export function addVersion(data) {
  return request({
    url: '/pms/version/',
    method: 'post',
    data: data
  })
}

// 修改版本信息
export function updateVersion(data) {
  return request({
    url: `/pms/version/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除版本信息
export function delVersion(id) {
  return request({
    url: `/pms/version/${id}/`,
    method: 'delete'
  })
}

// 查询部门下拉树结构
export function treeselect(query) {
  return request({
    url: '/pms/version/treeselect/',
    method: 'get',
    params: query
  })
}