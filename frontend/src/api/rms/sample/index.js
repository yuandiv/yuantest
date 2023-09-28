import request from '@/utils/request'

// 查询样本列表
export function listSample(query) {
    return request({
        url: '/rms/sample/',
        method: 'get',
        params: query
    })
}

// 查询样本详细
export function getSample(id) {
    return request({
        url: `/rms/sample/${id}/`,
        method: 'get',
    })
}

// 新增定时样本
export function addSample(data) {
    return request({
        url: '/rms/sample/',
        method: 'post',
        data: data
    })
}

// 删除定时样本
export function delSample(id) {
    return request({
        url: `/rms/sample/${id}/`,
        method: 'delete'
    })
}

// 修改定时样本
export function updateSample(data) {
    return request({
        url: `/rms/sample/${data.id}/`,
        method: 'put',
        data: data,
    })
}

// 启动样本分析，设置接口超时时间为36000000毫秒，10小时
export function startSample(data) {
    return request({
        url: '/rms/sample/start',
        method: 'put',
        data: data,
        timeout: 36000000
    })
}

// 停止样本分析
export function stopSample(data) {
    return request({
        url: '/rms/sample/stop',
        method: 'put',
        data: data
    })
}

// 停止样本分析
export function listFiles(query) {
    return request({
        url: '/rms/sample/files',
        method: 'get',
        params: query
    })
}