import request from '@/utils/request'

// 获取路由
export const getRouters = () => {
  return request({
    url: 'system/router/getRouters/',
    method: 'get'
  })
}