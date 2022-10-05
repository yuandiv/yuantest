import request from '@/utils/request'

// 查询用例库信息列表
export function listLibrary(query) {
  return request({
    url: '/tms/library/',
    method: 'get',
    params: query
  })
}

// 查询用例库信息详细
export function getLibrary(id) {
  return request({
    url: `/tms/library/${id}/`,
    method: 'get'
  })
}

// 新增用例库信息
export function addLibrary(data) {
  return request({
    url: '/tms/library/',
    method: 'post',
    data: data
  })
}

// 修改用例库信息
export function updateLibrary(data) {
  return request({
    url: `/tms/library/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除用例库信息
export function delLibrary(id) {
  return request({
    url: `/tms/library/${id}/`,
    method: 'delete'
  })
}