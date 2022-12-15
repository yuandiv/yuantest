import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/base";

// 查询用例日志列表
export function listJobLog(query) {
  return request({
    url: '/tms/joblog/',
    method: 'get',
    params: query
  })
}

// 查询用例历史日志
export function listTestRecord(query) {
  return request({
    url: '/tms/joblog/record/',
    method: 'get',
    params: query
  })
}

// 查询用例详细
export function getJobLog(id) {
  return request({
    url: `/tms/joblog/${parseStrEmpty(id)}/`,
    method: 'get'
  })
}

// 删除执行日志
export function delJobLog(id) {
  return request({
    url: `/tms/joblog/${id}/`,
    method: 'delete'
  })
}

// 修改用例执行日志
export function updateJobLog(data) {
  return request({
    url: `/tms/joblog/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 批量删除执行日志
export function multipleDelJobLog(data) {
  return request({
    url: `/tms/joblog/multiple_delete/`,
    method: 'delete',
    data: data
  })
}