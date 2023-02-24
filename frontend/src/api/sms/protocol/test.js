import request from '@/utils/request'

// 查询协议用例列表
export function listTest(query) {
    return request({
        url: '/sms/protocol/test/',
        method: 'get',
        params: query
    })
}

// 查询协议用例详细
export function getTest(id) {
    return request({
        url: `/sms/protocol/test/${id}/`,
        method: 'get'
    })
}

// 查询协议用例详细历史
export function getHistory(id) {
    return request({
        url: `/sms/protocol/test/${id}/history/`,
        method: 'get',
    })
}

// 新增协议用例
export function addTest(data) {
    return request({
        url: '/sms/protocol/test/',
        method: 'post',
        data: data
    })
}

// 修改协议用例
export function updateTest(data) {
    return request({
        url: `/sms/protocol/test/${data.id}/`,
        method: 'put',
        data: data
    })
}

// 删除协议用例
export function delTest(id) {
    return request({
        url: `/sms/protocol/test/${id}/`,
        method: 'delete'
    })
}