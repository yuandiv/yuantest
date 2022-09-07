import request from '@/utils/request'

// 查询需求信息列表
export function listRequirement(query) {
  return request({
    url: '/ptms/requirement/',
    method: 'get',
    params: query
  })
}

// 查询需求信息详细
export function getRequirement(id) {
  return request({
    url: `/ptms/requirement/${id}/`,
    method: 'get'
  })
}

// 新增需求信息
export function addRequirement(data) {
  return request({
    url: '/ptms/requirement/',
    method: 'post',
    data: data
  })
}

// 修改需求信息
export function updateRequirement(data) {
  return request({
    url: `/ptms/requirement/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除需求信息
export function delRequirement(id) {
  return request({
    url: `/ptms/requirement/${id}/`,
    method: 'delete'
  })
}