import request from '@/utils/request'

// 登录方法
export function login(username, password, captcha, id) {
  const data = {
    username,
    password,
    captcha,
    id
  }
  return request({
    url: '/sys/login',
    headers: {
      isToken: false
    },
    method: 'post',
    data: data
  })
}

// 注册方法
export function register(data) {
  return request({
    url: '/sys/register',
    headers: {
      isToken: false
    },
    method: 'post',
    data: data
  })
}

// 获取用户详细信息
export function getInfo() {
  return request({
    url: '/sys/user/get_info/',
    method: 'get'
  })
}

// 退出方法
export function logout(data) {
  return request({
    url: '/sys/logout',
    method: 'post',
    data: data
  })
}

// 刷新token
export function refreshToken(refresh) {
  return request({
    url: 'token/refresh',
    method: 'post',
    data: {
      refresh: refresh
    }
  })
}

// 获取验证码
export function getCodeImg() {
  return request({
    url: '/sys/captcha',
    headers: {
      isToken: false
    },
    method: 'get',
    timeout: 20000
  })
}