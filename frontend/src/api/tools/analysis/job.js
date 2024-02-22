import request from '@/utils/request'
export const urlPrefix = '/tools/analysis/job/'
// 查询分析任务列表
export function listAnalysisJob(query) {
    return request({
        url: urlPrefix,
        method: 'get',
        params: query
    })
}

// 查询分析任务详细
export function getAnalysisJob(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'get',
    })
}

// 新增分析任务
export function addAnalysisJob(data) {
    return request({
        url: urlPrefix,
        method: 'post',
        data: data
    })
}

// 删除分析任务
export function delAnalysisJob(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'delete'
    })
}

// 修改分析任务
export function updateAnalysisJob(data) {
    return request({
        url: urlPrefix + `${data.id}/`,
        method: 'put',
        data: data,
    })
}

// 启动分析任务
export function startAnalysisJob(data) {
    return request({
        url: urlPrefix + 'start/',
        method: 'put',
        data: data
    })
}

// 停止分析任务
export function stopAnalysisJob(data) {
    return request({
        url: urlPrefix + 'stop/',
        method: 'put',
        data: data
    })
}