import request from '@/utils/request'

export const urlPrefix = '/system/file/'

export function GetFileList(query) {
  return request({
    url: urlPrefix,
    method: 'get',
    params: query
  })
}

export function AddFileObj(data) {
  return request({
    url: urlPrefix,
    method: 'post',
    data: data
  })
}

export function UpdateFileObj(data) {
  return request({
    url: urlPrefix + data.id + '/',
    method: 'put',
    data: data
  })
}

export function DelFileObj(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'delete',
  })
}
