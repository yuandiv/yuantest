import request from '@/utils/request'

// 查询节点信息列表
export function listNode(query) {
  return request({
    url: '/oms/node/',
    method: 'get',
    params: query
  })
}

// 查询节点信息详细
export function getNode(id) {
  return request({
    url: `/oms/node/${id}/`,
    method: 'get'
  })
}

// 查询节点详细历史
export function getHistory(id) {
  return request({
    url: `/oms/node/${id}/history/`,
    method: 'get',
  })
}

// 新增节点信息
export function addNode(data) {
  return request({
    url: '/oms/node/',
    method: 'post',
    data: data
  })
}

// 修改节点信息
export function updateNode(data) {
  return request({
    url: `/oms/node/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除节点信息
export function delNode(id) {
  return request({
    url: `/oms/node/${id}/`,
    method: 'delete'
  })
}