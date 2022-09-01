import request from '@/utils/request'

// 查询版本信息列表
export function listVersion(query) {
  return request({
    url: '/ptms/version/',
    method: 'get',
    params: query
  })
}

// 查询版本信息详细
export function getVersion(id) {
  return request({
    url: `/ptms/version/${id}/`,
    method: 'get'
  })
}

// 新增版本信息
export function addVersion(data) {
  return request({
    url: '/ptms/version/',
    method: 'post',
    data: data
  })
}

// 修改版本信息
export function updateVersion(data) {
  return request({
    url: `/ptms/version/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除版本信息
export function delVersion(id) {
  return request({
    url: `/ptms/version/${id}/`,
    method: 'delete'
  })
}
