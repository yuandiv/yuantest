import request from '@/utils/request'

// 查询迭代信息列表
export function listIterate(query) {
  return request({
    url: '/ptms/iterate/',
    method: 'get',
    params: query
  })
}

// 查询迭代信息详细
export function getIterate(id) {
  return request({
    url: `/ptms/iterate/${id}/`,
    method: 'get'
  })
}

// 新增迭代信息
export function addIterate(data) {
  return request({
    url: '/ptms/iterate/',
    method: 'post',
    data: data
  })
}

// 修改迭代信息
export function updateIterate(data) {
  return request({
    url: `/ptms/iterate/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除迭代信息
export function delIterate(id) {
  return request({
    url: `/ptms/iterate/${id}/`,
    method: 'delete'
  })
}
