import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/base";

// 查询缺陷操作列表
export function listBugOperate(query) {
  return request({
    url: '/tms/bug/operate/',
    method: 'get',
    params: query
  })
}

// 查询缺陷操作详细
export function getBugOperate(id) {
  return request({
    url: `/tms/bug/operate/${parseStrEmpty(id)}/`,
    method: 'get'
  })
}

// 新增缺陷操作
export function addBugOperate(data) {
  return request({
    url: '/tms/bug/operate/',
    method: 'post',
    data: data
  })
}

// 修改缺陷操作
export function updateBugOperate(data) {
  return request({
    url: `/tms/bug/operate/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除缺陷操作
export function delBugOperate(id) {
  return request({
    url: `/tms/bug/operate/${id}/`,
    method: 'delete'
  })
}