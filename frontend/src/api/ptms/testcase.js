import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/ruoyi";

// 查询用户列表
export function listTestcase(query) {
  return request({
    url: '/ptms/testcase/',
    method: 'get',
    params: query
  })
}

// 查询用户详细
export function getTestcase(id) {
  return request({
    url: `/ptms/testcase/${parseStrEmpty(id)}/`,
    method: 'get'
  })
}

// 新增用户
export function addTestcase(data) {
  return request({
    url: '/ptms/testcase/',
    method: 'post',
    data: data
  })
}

// 修改用户
export function updateTestcase(data) {
  return request({
    url: `/ptms/testcase/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除用户
export function delTestcase(id) {
  return request({
    url: `/ptms/testcase/${id}/`,
    method: 'delete'
  })
}

// 用户状态修改
export function changeTestcaseStatus(id,status) {
  return request({
    url: `/ptms/testcase/${id}/change_status`,
    method: 'put',
    data: status
  })
}