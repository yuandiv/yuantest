import request from '@/utils/request'
export const urlPrefix = '/rms/sample/job/'
// 查询样本列表
export function listSampleJob(query) {
    return request({
        url: urlPrefix,
        method: 'get',
        params: query
    })
}

// 查询样本详细
export function getSampleJob(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'get',
    })
}

// 新增定时样本
export function addSampleJob(data) {
    return request({
        url: urlPrefix,
        method: 'post',
        data: data
    })
}

// 删除定时样本
export function delSampleJob(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'delete'
    })
}

// 修改定时样本
export function updateSampleJob(data) {
    return request({
        url: urlPrefix + `${data.id}/`,
        method: 'put',
        data: data,
    })
}

// 启动样本分析，设置接口超时时间为36000000毫秒，10小时
export function startSampleJob(data) {
    return request({
        url: urlPrefix + 'start/',
        method: 'put',
        data: data,
        timeout: 36000000
    })
}

// 停止样本分析
export function stopSampleJob(data) {
    return request({
        url: urlPrefix + 'stop/',
        method: 'put',
        data: data
    })
}