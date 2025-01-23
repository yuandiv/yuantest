import request from '@/utils/request'
export const urlPrefix = '/oms/hawkeye/job/plugin/'
// 查询任务插件列表
export function listHawkeyeJobPlugin(query) {
    return request({
        url: urlPrefix,
        method: 'get',
        params: query
    })
}

// 查询任务插件详细
export function getHawkeyeJobPlugin(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'get',
    })
}

// 新增任务插件
export function addHawkeyeJobPlugin(data) {
    return request({
        url: urlPrefix,
        method: 'post',
        data: data
    })
}

// 删除任务插件
export function delHawkeyeJobPlugin(id) {
    return request({
        url: urlPrefix + `${id}/`,
        method: 'delete'
    })
}

// 修改任务插件
export function updateHawkeyeJobPlugin(data) {
    return request({
        url: urlPrefix + `${data.id}/`,
        method: 'put',
        data: data,
    })
}