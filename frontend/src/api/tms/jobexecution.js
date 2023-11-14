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

// 获取定时任务执行结果
export function getExecutionJobStatistic(id) {
    return request({
        url: `/tms/jobexecution/${id}/statistic/`,
        method: 'get'
    });
}

// 查询定时任务执行通过率
export function getExecutionJobPassRate(id) {
    return request({
        url: `/tms/jobexecution/${id}/passrate/`,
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