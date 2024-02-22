import request from '@/utils/request'
export const urlPrefix = '/tools/analysis/info/'
// 查询分析详情列表
export function listAnalysisInfo(query) {
    return request({
        url: urlPrefix,
        method: 'get',
        params: query
    })
}

// 查询分析详情详细
export function getAnalysisInfo(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'get',
    })
}

// 新增分析详情
export function addAnalysisInfo(data) {
    return request({
        url: urlPrefix,
        method: 'post',
        data: data
    })
}

// 删除分析详情
export function delAnalysisInfo(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'delete'
    })
}

// 修改分析详情
export function updateAnalysisInfo(data) {
    return request({
        url: urlPrefix + `${data.id}/`,
        method: 'put',
        data: data,
    })
}