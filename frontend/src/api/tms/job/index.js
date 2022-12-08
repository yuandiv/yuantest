import request from '@/utils/request'

// 查询执行日志列表
export function listJob(query) {
  return request({
    url: '/tms/job/',
    method: 'get',
    params: query
  })
}

// 查询执行日志详细
export function getJob(id) {
  return request({
    url: `/tms/job/${id}/`,
    method: 'get',
  })
}

// 新增定时任务
export function addJob(data) {
  return request({
    url: '/tms/job/',
    method: 'post',
    data: data
  })
}

// 删除执行日志
export function delJob(id) {
  return request({
    url: `/tms/job/${id}/`,
    method: 'delete'
  })
}

// 修改用例执行日志
export function updateJob(data) {
  return request({
    url: `/tms/job/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 批量删除执行日志
export function multipleDelJob(data) {
  return request({
    url: `/tms/job/multiple_delete/`,
    method: 'delete',
    data: data
  })
}

// 定时任务立即执行一次，设置接口超时时间为36000000毫秒，10小时
export function runJob(data) {
  return request({
    url: '/tms/job/run',
    method: 'put',
    data: data,
    timeout: 36000000
  })
}