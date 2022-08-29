import request from '@/utils/request'
export const urlPrefix = '/system/menu/'

// 查询菜单列表
export function listMenu(query) {
  return request({
    url: urlPrefix + '?page=1&limit=10000',
    method: 'get',
    params: query
  })
}

// 查询菜单详细
export function getMenu(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'get'
  })
}

// 查询菜单下拉树结构
export function treeselect() {
  return request({
    url: urlPrefix + 'treeselect/',
    method: 'get'
  })
}

// 新增菜单
export function addMenu(data) {
  return request({
    url: urlPrefix,
    method: 'post',
    data: data
  })
}

// 修改菜单
export function updateMenu(data) {
  return request({
    url: urlPrefix + data.id + '/',
    method: 'put',
    data: data
  })
}

// 删除菜单
export function delMenu(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'delete'
  })
}