import request from '@/utils/request'

// 查询角色列表
export function listRole(query) {
  return request({
    url: '/system/role/',
    method: 'get',
    params: query
  })
}

// 查询角色详细
export function getRole(id) {
  return request({
    url: `/system/role/${id}/`,
    method: 'get'
  })
}


// 新增角色
export function addRole(data) {
  return request({
    url: '/system/role/',
    method: 'post',
    data: data
  })
}

// 修改角色
export function updateRole(data) {
  return request({
    url: `/system/role/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 角色状态修改
export function changeRoleStatus(id,status) {
  return request({
    url: `/system/role/${id}/change_status`,
    method: 'put',
    data: status
  })
}

// 删除角色
export function delRole(id) {
  return request({
    url: `/system/role/${id}/`,
    method: 'delete'
  })
}

// 根据角色ID查询菜单下拉树结构
export function roleMenuTreeselect(id) {
  return request({
    url: `/system/role/${id}/get_menus`,
    method: 'get'
  })
}

// 根据角色ID查询部门树结构
export function roleDeptTreeselect(id) {
  return request({
    url: `/system/role/${id}/get_depts`,
    method: 'get'
  })
}

// 查询角色已授权用户列表
export function allocatedUserList(query) {
  return request({
    url: '/system/user/authUser/allocated',
    method: 'get',
    params: query
  })
}

// 查询角色未授权用户列表
export function unallocatedUserList(query) {
  return request({
    url: '/system/user/authUser/unallocated',
    method: 'get',
    params: query
  })
}

// 取消角色对应用户的授权
export function authUserCancel(data) {
  return request({
    url: '/system/user/authUser/cancel',
    method: 'put',
    data: data
  })
}

// 批量取消角色对应用户的授权
export function authUserCancelAll(data) {
  return request({
    url: '/system/user/authUser/cancel_all',
    method: 'put',
    params: data
  })
}

// 批量添加角色对应用户的授权
export function authUserSelectAll(data) {
  return request({
    url: '/system/user/authUser/select_all',
    method: 'put',
    params: data
  })
}