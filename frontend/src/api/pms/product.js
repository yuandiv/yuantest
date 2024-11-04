import request from '@/utils/request'

// 查询产品信息列表
export function listProduct(query) {
  return request({
    url: '/pms/product/',
    method: 'get',
    params: query
  })
}

// 查询产品信息详细
export function getProduct(id) {
  return request({
    url: `/pms/product/${id}/`,
    method: 'get'
  })
}

// 查询产品详细历史
export function getHistory(id) {
  return request({
    url: `/pms/product/${id}/history/`,
    method: 'get',
  })
}

// 查询产品信息详细
export function getFirstProduct() {
  return request({
    url: `/pms/product/first/`,
    method: 'get'
  })
}

// 新增产品信息
export function addProduct(data) {
  return request({
    url: '/pms/product/',
    method: 'post',
    data: data
  })
}

// 修改产品信息
export function updateProduct(data) {
  return request({
    url: `/pms/product/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除产品信息
export function delProduct(id) {
  return request({
    url: `/pms/product/${id}/`,
    method: 'delete'
  })
}

// 同步产品信息
export function syncProduct(data) {
  return request({
    url: `/pms/product/${data.id}/sync/`,
    method: 'put',
    data: data
  })
}