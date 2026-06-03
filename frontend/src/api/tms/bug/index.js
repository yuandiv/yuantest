import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/base";

// 查询缺陷列表
export function listBug(query) {
  return request({
    url: '/tms/bug/',
    method: 'get',
    params: query
  })
}

// 查询缺陷详细
export function getBug(id) {
  return request({
    url: `/tms/bug/${parseStrEmpty(id)}/`,
    method: 'get'
  })
}

// 查询缺陷详细历史
export function getHistory(id) {
  return request({
    url: `/tms/bug/${id}/history/`,
    method: 'get',
  })
}

// 新增缺陷
export function addBug(data) {
  return request({
    url: '/tms/bug/',
    method: 'post',
    data: data
  })
}

// 修改缺陷
export function updateBug(data) {
  return request({
    url: `/tms/bug/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除缺陷
export function delBug(id) {
  return request({
    url: `/tms/bug/${id}/`,
    method: 'delete'
  })
}

// 关联缺陷
export function associateBugs(data) {
  return request({
    url: `/tms/bug/${data.id}/associate_bugs/`,
    method: 'put',
    data: data
  })
}

export function getBugTransitions(id) {
  return request({
    url: `/tms/bug/${id}/transitions/`,
    method: 'get'
  })
}