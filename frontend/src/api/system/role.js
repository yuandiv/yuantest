import request from '@/utils/request'
export const rolePrefix = '/system/role/'
export const authUserPrefix = '/system/user/authUser/'

// 查询角色列表
export function listRole(query) {
  return request({
    url: rolePrefix,
    method: 'get',
    params: query
  })
}

// 查询角色详细
export function getRole(id) {
  return request({
    url: rolePrefix + id +'/',
    method: 'get'
  })
}


// 新增角色
export function addRole(data) {
  return request({
    url: rolePrefix,
    method: 'post',
    data: data
  })
}

// 修改角色
export function updateRole(data) {
  return request({
    url: rolePrefix + data.id + '/',
    method: 'put',
    data: data
  })
}

// 角色状态修改
export function changeRoleStatus(id,status) {
  return request({
    url: rolePrefix + `${id}/change_status/`,
    method: 'put',
    data: status
  })
}

// 删除角色
export function delRole(id) {
  return request({
    url: rolePrefix + id + '/',
    method: 'delete'
  })
}

// 根据角色ID查询菜单下拉树结构
export function roleMenuTreeselect(id) {
  return request({
    url: rolePrefix + `${id}/get_menus/`,
    method: 'get'
  })
}

// 根据角色ID查询部门树结构
export function roleDeptTreeselect(id) {
  return request({
    url: rolePrefix + `${id}/get_depts/`,
    method: 'get'
  })
}

// 查询角色已授权用户列表
export function allocatedUserList(query) {
  return request({
    url: authUserPrefix + 'allocated/',
    method: 'get',
    params: query
  })
}

// 查询角色未授权用户列表
export function unallocatedUserList(query) {
  return request({
    url: authUserPrefix + 'unallocated/',
    method: 'get',
    params: query
  })
}

// 取消角色对应用户的授权
export function authUserCancel(data) {
  return request({
    url: authUserPrefix + 'cancel/',
    method: 'put',
    data: data
  })
}

// 批量取消角色对应用户的授权
export function authUserCancelAll(data) {
  return request({
    url: authUserPrefix + 'cancel_all/',
    method: 'put',
    params: data
  })
}

// 批量添加角色对应用户的授权
export function authUserSelectAll(data) {
  return request({
    url: authUserPrefix + 'select_all/',
    method: 'put',
    params: data
  })
}