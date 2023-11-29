import { login, logout, getInfo } from '@/api/sys/login'
import { getToken, setToken, removeToken, tokenKey } from '@/utils/auth'
import defAva from '@/assets/images/profile.jpg'

const useUserStore = defineStore(
  'user',
  {
    state: () => ({
      token: getToken(tokenKey.access),
      id: '',
      name: '',
      avatar: '',
      roles: [],
      permissions: []
    }),
    actions: {
      // 登录
      login(userInfo) {
        const username = userInfo.username.trim()
        const password = userInfo.password
        const captcha = userInfo.captcha
        const id = userInfo.id
        return new Promise((resolve, reject) => {
          login(username, password, captcha, id).then(res => {
            setToken(tokenKey.access, res.data.access)
            setToken(tokenKey.refresh, res.data.refresh)
            this.token = res.data.access
            resolve()
          }).catch(error => {
            reject(error)
          })
        })
      },
      // 获取用户信息
      getInfo() {
        return new Promise((resolve, reject) => {
          getInfo().then(res => {
            const user = res.data.user
            const avatar = (user.avatar == "" || user.avatar == null) ? defAva : import.meta.env.VITE_APP_BASE_API + user.avatar;

            if (res.data.roles && res.data.roles.length > 0) { // 验证返回的roles是否是一个非空数组
              this.roles = res.data.roles
              this.permissions = res.data.permissions
            } else {
              this.roles = ['ROLE_DEFAULT']
            }
            this.id = user.id
            this.name = user.username
            this.avatar = avatar;
            resolve(res)
          }).catch(error => {
            reject(error)
          })
        })
      },
      // 退出系统
      logOut() {
        return new Promise((resolve, reject) => {
          logout(this.token).then(() => {
            this.token = ''
            this.roles = []
            this.permissions = []
            removeToken(tokenKey.access)
            removeToken(tokenKey.refresh)
            resolve()
          }).catch(error => {
            reject(error)
          })
        })
      },
      // 前端退出系统
      async fadeOut() {
        try {
          return await new Promise((resolve, reject) => {
            this.token = ''
            this.roles = []
            this.permissions = []
            removeToken(tokenKey.access)
            removeToken(tokenKey.refresh)
            resolve()
          })
        } catch (error) {
          reject(error)
        }
      }
    }
  })

export default useUserStore
