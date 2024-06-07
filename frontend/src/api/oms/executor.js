import request from '@/utils/request'

// 查询执行机信息列表
export function listExecutor(query) {
  return request({
    url: '/oms/executor/',
    method: 'get',
    params: query
  })
}

// 查询执行机信息详细
export function getExecutor(id) {
  return request({
    url: `/oms/executor/${id}/`,
    method: 'get'
  })
}

// 查询执行机详细历史
export function getHistory(id) {
  return request({
    url: `/oms/executor/${id}/history/`,
    method: 'get',
  })
}

// 新增执行机信息
export function addExecutor(data) {
  return request({
    url: '/oms/executor/',
    method: 'post',
    data: data
  })
}

// 修改执行机信息
export function updateExecutor(data) {
  return request({
    url: `/oms/executor/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除执行机信息
export function delExecutor(id) {
  return request({
    url: `/oms/executor/${id}/`,
    method: 'delete'
  })
}