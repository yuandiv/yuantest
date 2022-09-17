import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/ruoyi";

// 查询用例列表
export function listTestCase(query) {
  return request({
    url: '/ptms/testcase/',
    method: 'get',
    params: query
  })
}

// 查询用例详细
export function getTestCase(id) {
  return request({
    url: `/ptms/testcase/${parseStrEmpty(id)}/`,
    method: 'get'
  })
}

// 新增用例
export function addTestCase(data) {
  return request({
    url: '/ptms/testcase/',
    method: 'post',
    data: data
  })
}

// 修改用例
export function updateTestCase(data) {
  return request({
    url: `/ptms/testcase/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除用例
export function delTestCase(id) {
  return request({
    url: `/ptms/testcase/${id}/`,
    method: 'delete'
  })
}