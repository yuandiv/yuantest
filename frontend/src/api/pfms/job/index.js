import request from '@/utils/request'

// 查询定时任务调度列表
export function listJob(query) {
  return request({
    url: '/stms/job/',
    method: 'get',
    params: query
  })
}

// 查询定时任务调度详细
export function getJob(id) {
  return request({
    url: `/stms/job/${id}/`,
    method: 'get'
  })
}

// 新增定时任务调度
export function addJob(data) {
  return request({
    url: '/stms/job/',
    method: 'post',
    data: data
  })
}

// 修改定时任务调度
export function updateJob(data) {
  return request({
    url: `/stms/job/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除定时任务调度
export function delJob(id) {
  return request({
    url: `/stms/job/${id}/`,
    method: 'delete'
  })
}

// 任务状态修改
export function changeJobStatus(jobId, status) {
  const data = {
    jobId,
    status
  }
  return request({
    url: '/stms/job/changeStatus',
    method: 'put',
    data: data
  })
}

// 定时任务立即执行一次，设置接口超时时间为36000000毫秒，10小时
export function runJob(data) {
  return request({
    url: '/stms/job/run',
    method: 'put',
    data: data,
    timeout: 36000000
  })
}