import request from '@/utils/request'
export const urlPrefix = '/system/notice/'

// 查询公告列表
export function listNotice(query) {
  return request({
    url: urlPrefix,
    method: 'get',
    params: query
  })
}

// 查询公告详细
export function getNotice(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'get'
  })
}

// 新增公告
export function addNotice(data) {
  return request({
    url: urlPrefix,
    method: 'post',
    data: data
  })
}

// 修改公告
export function updateNotice(data) {
  return request({
    url: urlPrefix + data.id + '/',
    method: 'put',
    data: data
  })
}

// 删除公告
export function delNotice(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'delete'
  })
}