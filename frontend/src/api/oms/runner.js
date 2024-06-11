import request from '@/utils/request'

// 查询执行机信息列表
export function listRunner(query) {
  return request({
    url: '/oms/runner/',
    method: 'get',
    params: query
  })
}

// 查询执行机信息详细
export function getRunner(id) {
  return request({
    url: `/oms/runner/${id}/`,
    method: 'get'
  })
}

// 查询执行机详细历史
export function getHistory(id) {
  return request({
    url: `/oms/runner/${id}/history/`,
    method: 'get',
  })
}

// 新增执行机信息
export function addRunner(data) {
  return request({
    url: '/oms/runner/',
    method: 'post',
    data: data
  })
}

// 修改执行机信息
export function updateRunner(data) {
  return request({
    url: `/oms/runner/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除执行机信息
export function delRunner(id) {
  return request({
    url: `/oms/runner/${id}/`,
    method: 'delete'
  })
}