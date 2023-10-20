import request from '@/utils/request'
export const urlPrefix = '/rms/sample/data/'
// 查询样本列表
export function listSampleData(query) {
    return request({
        url: urlPrefix,
        method: 'get',
        params: query
    })
}

// 查询样本详细
export function getSampleData(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'get',
    })
}

// 新增定时样本
export function addSampleData(data) {
    return request({
        url: urlPrefix,
        method: 'post',
        data: data
    })
}

// 删除定时样本
export function delSampleData(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'delete'
    })
}

// 修改定时样本
export function updateSampleData(data) {
    return request({
        url: urlPrefix + `${data.id}/`,
        method: 'put',
        data: data,
    })
}

// 启动样本分析，设置接口超时时间为36000000毫秒，10小时
export function startSampleData(data) {
    return request({
        url: urlPrefix + 'start',
        method: 'put',
        data: data,
        timeout: 36000000
    })
}

// 停止样本分析
export function stopSampleData(data) {
    return request({
        url: urlPrefix + 'stop',
        method: 'put',
        data: data
    })
}