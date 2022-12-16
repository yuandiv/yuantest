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

// 启动定时任务，设置接口超时时间为36000000毫秒，10小时
export function startJob(data) {
  return request({
    url: '/tms/job/start',
    method: 'put',
    data: data,
    timeout: 36000000
  })
}

// 停止定时任务
export function stopJob(data) {
  return request({
    url: '/tms/job/stop',
    method: 'put',
    data: data
  })
}

// 暂停定时任务
export function pauseJob(data) {
  return request({
    url: '/tms/job/pause',
    method: 'put',
    data: data
  })
}

// 恢复定时任务
export function resumeJob(data) {
  return request({
    url: '/tms/job/resume',
    method: 'put',
    data: data
  })
}

// 停止所有定时任务
export function stopJobAll(data) {
  return request({
    url: '/tms/job/stop_all',
    method: 'put',
    data: data
  })
}