import request from '@/utils/request'

// 获取路由
export const getRouters = () => {
  return request({
    url: 'system/router/get_routers/',
    method: 'get'
  })
}