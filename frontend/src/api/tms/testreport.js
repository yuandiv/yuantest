import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/base";

// 查询测试报告列表
export function listTestReport(query) {
  return request({
    url: '/tms/testreport/',
    method: 'get',
    params: query
  })
}

// 查询测试报告详细
export function getTestReport(id) {
  return request({
    url: `/tms/testreport/${parseStrEmpty(id)}/`,
    method: 'get'
  })
}

// 查询测试报告详细历史
export function getHistory(id) {
  return request({
    url: `/tms/testreport/${id}/history/`,
    method: 'get',
  })
}

// 新增测试报告
export function addTestReport(data) {
  return request({
    url: '/tms/testreport/',
    method: 'post',
    data: data
  })
}

// 修改测试报告
export function updateTestReport(data) {
  return request({
    url: `/tms/testreport/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除测试报告
export function delTestReport(id) {
  return request({
    url: `/tms/testreport/${id}/`,
    method: 'delete'
  })
}