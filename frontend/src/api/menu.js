import request from '@/utils/request'

// 获取路由
export const getRouters = () => {
  return request({
    // url: 'system/menu/web_router',
    url: 'system/router/get_router',
    method: 'get'
  })
}