import request from '@/utils/request'

export const urlPrefix = '/api/system/file/'

export function GetFileList (query) {
    return request({
      url: urlPrefix,
      method: 'get',
      params: query
    })
  }
  
  export function AddFileObj (obj) {
    return request({
      url: urlPrefix,
      method: 'post',
      data: obj
    })
  }
  
  export function UpdateFileObj (obj) {
    return request({
      url: urlPrefix + obj.id + '/',
      method: 'put',
      data: obj
    })
  }
  
  export function DelFileObj (id) {
    return request({
      url: urlPrefix + id + '/',
      method: 'delete',
      data: { id }
    })
  }
  