import request from '@/utils/request'
export const urlPrefix = '/rms/sample/file/'
// 查询样本列表
export function listSampleFile(query) {
    return request({
        url: urlPrefix,
        method: 'get',
        params: query
    })
}

// 查询样本详细
export function getSampleFile(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'get',
    })
}

// 新增定时样本
export function addSampleFile(data) {
    return request({
        url: urlPrefix,
        method: 'post',
        data: data
    })
}

// 删除定时样本
export function delSampleFile(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'delete'
    })
}

// 修改定时样本
export function updateSampleFile(data) {
    return request({
        url: urlPrefix + `${data.id}/`,
        method: 'put',
        data: data,
    })
}