import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/base";

// 查询用例日志列表
export function listTestLog(query) {
  return request({
    url: '/tms/testlog/',
    method: 'get',
    params: query
  })
}

// 查询用例历史日志
export function listTestRecord(query) {
  return request({
    url: '/tms/testlog/record/',
    method: 'get',
    params: query
  })
}

// 查询用例详细
export function getTestLog(id) {
  return request({
    url: `/tms/testlog/${parseStrEmpty(id)}/`,
    method: 'get'
  })
}

// 删除执行日志
export function delTestLog(id) {
  return request({
    url: `/tms/testlog/${id}/`,
    method: 'delete'
  })
}

// 修改用例执行日志
export function updateTestLog(data) {
  return request({
    url: `/tms/testlog/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 批量删除执行日志
export function multipleDelTestLog(data) {
  return request({
    url: `/tms/testlog/multiple_delete/`,
    method: 'delete',
    data: data
  })
}