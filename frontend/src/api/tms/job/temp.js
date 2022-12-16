import request from '@/utils/request'

// 查询定时任务调度列表
export function listJobTemp(query) {
  return request({
    url: '/tms/jobtemp/',
    method: 'get',
    params: query
  })
}

// 查询定时任务调度详细
export function getJobTemp(id) {
  return request({
    url: `/tms/jobtemp/${id}/`,
    method: 'get'
  })
}

// 新增定时任务调度
export function addJobTemp(data) {
  return request({
    url: '/tms/jobtemp/',
    method: 'post',
    data: data
  })
}

// 修改定时任务调度
export function updateJobTemp(data) {
  return request({
    url: `/tms/jobtemp/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除定时任务调度
export function delJobTemp(id) {
  return request({
    url: `/tms/jobtemp/${id}/`,
    method: 'delete'
  })
}

// 任务状态修改
export function changeJobTempStatus(jobId, status) {
  const data = {
    jobId,
    status
  }
  return request({
    url: '/tms/jobtemp/changeStatus',
    method: 'put',
    data: data
  })
}

// 定时任务立即执行一次，设置接口超时时间为36000000毫秒，10小时
export function startJobTemp(data) {
  return request({
    url: '/tms/jobtemp/start',
    method: 'put',
    data: data,
    timeout: 36000000
  })
}