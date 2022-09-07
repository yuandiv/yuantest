import request from '@/utils/request'

// 查询特性信息列表
export function listFeature(query) {
  return request({
    url: '/ptms/feature/',
    method: 'get',
    params: query
  })
}

// 查询特性信息详细
export function getFeature(id) {
  return request({
    url: `/ptms/feature/${id}/`,
    method: 'get'
  })
}

// 新增特性信息
export function addFeature(data) {
  return request({
    url: '/ptms/feature/',
    method: 'post',
    data: data
  })
}

// 修改特性信息
export function updateFeature(data) {
  return request({
    url: `/ptms/feature/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除特性信息
export function delFeature(id) {
  return request({
    url: `/ptms/feature/${id}/`,
    method: 'delete'
  })
}
