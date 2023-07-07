import request from '@/utils/request'

// 查询定时任务执行信息列表
export function listExecutionJob(query) {
    return request({
        url: '/tms/jobexecution/',
        method: 'get',
        params: query
    });
}

// 查询定时任务执行信息
export function getExecutionJob(id) {
    return request({
        url: `/tms/jobexecution/${id}/`,
        method: 'get',
    });
}

// 修改定时任务执行信息
export function updateExecutionJob(data) {
    return request({
        url: `/tms/jobexecution/${data.id}/`,
        method: 'put',
        data: data,
    });
}

// 删除定时任务执行信息
export function delExecutionJob(id) {
    return request({
        url: `/tms/jobexecution/${id}/`,
        method: 'delete'
    });
}

// 获取定时任务执行结果
export function getExecutionJobResults(id) {
    return request({
        url: `/tms/jobexecution/${id}/results/`,
        method: 'get'
    });
}