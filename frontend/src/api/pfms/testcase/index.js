import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/ruoyi";

// 查询用例列表
export function listTestcase(query) {
  return request({
    url: '/pfms/testcase/',
    method: 'get',
    params: query
  })
}

// 查询用例详细
export function getTestcase(id) {
  return request({
    url: `/pfms/testcase/${parseStrEmpty(id)}/`,
    method: 'get'
  })
}

// 新增用例
export function addTestcase(data) {
  return request({
    url: '/pfms/testcase/',
    method: 'post',
    data: data
  })
}

// 修改用例
export function updateTestcase(data) {
  return request({
    url: `/pfms/testcase/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除用例
export function delTestcase(id) {
  return request({
    url: `/pfms/testcase/${id}/`,
    method: 'delete'
  })
}