import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/ruoyi";
export const userPrefix = '/system/user/'
export const userProfilePrefix = '/system/user/profile/'
export const authRolePrefix = '/system/role/authRole/'

// 查询用户列表
export function listUser(query) {
  return request({
    url: userPrefix,
    method: 'get',
    params: query
  })
}

// 查询用户详细
export function getUser(id) {
  return request({
    url: userPrefix + parseStrEmpty(id) + '/',
    method: 'get'
  })
}

// 新增用户
export function addUser(data) {
  return request({
    url: userPrefix,
    method: 'post',
    data: data
  })
}

// 修改用户
export function updateUser(id, data) {
  return request({
    url: userPrefix + id + '/',
    method: 'put',
    data: data
  })
}

// 删除用户
export function delUser(id) {
  return request({
    url: userPrefix + id + '/',
    method: 'delete'
  })
}

// 用户密码重置
export function resetUserPwd(data) {
  return request({
    url: userPrefix + `${data.id}/reset_password/`,
    method: 'put',
    data: data
  })
}

// 用户状态修改
export function changeUserStatus(id, status) {
  return request({
    url: userPrefix + `${id}/change_status/`,
    method: 'put',
    data: status
  })
}

// 查询用户个人信息
export function getUserProfile() {
  return request({
    url: userProfilePrefix,
    method: 'get'
  })
}

// 修改用户个人信息
export function updateUserProfile(data) {
  return request({
    url: userProfilePrefix,
    method: 'put',
    data: data
  })
}

// 用户密码重置
export function updateUserPwd(oldPassword, newPassword) {
  const data = {
    oldPassword,
    newPassword
  }
  return request({
    url: userProfilePrefix + 'updatePwd/',
    method: 'put',
    params: data
  })
}

// 用户头像上传
export function uploadAvatar(data) {
  return request({
    url: userProfilePrefix + 'avatar/',
    method: 'post',
    data: data
  })
}

// 查询用户已授权角色列表
export function allocatedRoleList(query) {
  return request({
    url: authRolePrefix + 'allocated/',
    method: 'get',
    params: query
  })
}

// 查询用户未授权角色列表
export function unallocatedRoleList(query) {
  return request({
    url: authRolePrefix + 'unallocated/',
    method: 'get',
    params: query
  })
}

// 取消用户对应角色的授权
export function authRoleCancel(data) {
  return request({
    url: authRolePrefix + 'cancel/',
    method: 'put',
    data: data
  })
}

// 批量取消用户对应角色的授权
export function authRoleCancelAll(data) {
  return request({
    url: authRolePrefix + 'cancel_all/',
    method: 'put',
    params: data
  })
}

// 批量添加用户对应角色的授权
export function authRoleSelectAll(data) {
  return request({
    url: authRolePrefix + 'select_all/',
    method: 'put',
    params: data
  })
}