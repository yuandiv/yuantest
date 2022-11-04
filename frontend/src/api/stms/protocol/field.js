import request from '@/utils/request'

// 查询字典数据列表
export function listField(query) {
  return request({
    url: '/stms/protocol/field/',
    method: 'get',
    params: query
  })
}

// 查询字典数据详细
export function getField(id) {
  return request({
    url: `/stms/protocol/field/${id}/`,
    method: 'get'
  })
}

// 根据字典类型查询字典数据信息
export function getFields(protocol) {
  return request({
    url: `/stms/protocol/field/?protocol=${protocol}`,
    method: 'get'
  })
}

// 新增字典数据
export function addField(data) {
  return request({
    url: '/stms/protocol/field/',
    method: 'post',
    data: data
  })
}

// 修改字典数据
export function updateField(data) {
  return request({
    url: `/stms/protocol/field/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除字典数据
export function delField(id) {
  return request({
    url: `/stms/protocol/field/${id}/`,
    method: 'delete'
  })
}
