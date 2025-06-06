import request from '@/utils/request'
export const urlPrefix = '/sys/config/'

// 查询参数列表
export function listConfig(query) {
  return request({
    url: urlPrefix,
    method: 'get',
    params: query
  })
}

// 查询参数详细
export function getConfig(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'get'
  })
}

// 根据参数键名查询参数值
export function getConfigValue(key) {
  return request({
    url: urlPrefix + `?key=${key}`,
    method: 'get'
  })
}

// 新增参数配置
export function addConfig(data) {
  return request({
    url: urlPrefix,
    method: 'post',
    data: data
  })
}

// 修改参数配置
export function updateConfig(data) {
  return request({
    url: urlPrefix + data.id + '/',
    method: 'put',
    data: data
  })
}

// 删除参数配置
export function delConfig(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'delete'
  })
}

// 刷新参数缓存
export function refreshCache() {
  return request({
    url: urlPrefix + 'refreshCache/',
    method: 'delete'
  })
}
