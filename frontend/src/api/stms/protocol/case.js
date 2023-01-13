import request from '@/utils/request'

// 查询协议用例列表
export function listCase(query) {
    return request({
        url: '/stms/protocol/case/',
        method: 'get',
        params: query
    })
}

// 查询协议用例详细
export function getCase(id) {
    return request({
        url: `/stms/protocol/case/${id}/`,
        method: 'get'
    })
}

// 根据协议字段查询协议用例信息
export function getCases(field) {
    return request({
        url: `/stms/protocol/case/?field=${field}`,
        method: 'get'
    })
}

// 新增协议用例
export function addCase(data) {
    return request({
        url: '/stms/protocol/case/',
        method: 'post',
        data: data
    })
}

// 修改协议用例
export function updateCase(data) {
    return request({
        url: `/stms/protocol/case/${data.id}/`,
        method: 'put',
        data: data
    })
}

// 删除协议用例
export function delCase(id) {
    return request({
        url: `/stms/protocol/case/${id}/`,
        method: 'delete'
    })
}
