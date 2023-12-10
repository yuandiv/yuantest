import request from '@/utils/request'
export const urlPrefix = '/tools/analysis/file/'
// 查询分析文件列表
export function listAnalysisFile(query) {
    return request({
        url: urlPrefix,
        method: 'get',
        params: query
    })
}

// 查询分析文件详细
export function getAnalysisFile(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'get',
    })
}

// 新增分析文件
export function addAnalysisFile(data) {
    return request({
        url: urlPrefix,
        method: 'post',
        data: data
    })
}

// 删除分析文件
export function delAnalysisFile(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'delete'
    })
}

// 修改分析文件
export function updateAnalysisFile(data) {
    return request({
        url: urlPrefix + `${data.id}/`,
        method: 'put',
        data: data,
    })
}