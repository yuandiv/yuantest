import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/base";

// 查询用例列表
export function listTestCase(query) {
  return request({
    url: '/tms/testcase/',
    method: 'get',
    params: query
  })
}

// 查询用例详细
export function getTestCase(id) {
  return request({
    url: `/tms/testcase/${parseStrEmpty(id)}/`,
    method: 'get'
  })
}

// 查询用例详细历史
export function getHistory(id) {
  return request({
    url: `/tms/testcase/${id}/history/`,
    method: 'get',
  })
}

// 新增用例
export function addTestCase(data) {
  return request({
    url: '/tms/testcase/',
    method: 'post',
    data: data
  })
}

// 修改用例
export function updateTestCase(data) {
  return request({
    url: `/tms/testcase/${data.id}/`,
    method: 'put',
    data: data
  })
}

// 删除用例
export function delTestCase(id) {
  return request({
    url: `/tms/testcase/${id}/`,
    method: 'delete'
  })
}

// 生成用例脚本模板
export function getTemplate(id) {
  return request({
    url: `/tms/testcase/${id}/template/`,
    method: 'get'
  });
}

// 导入脚本
export function importScript(data) {
  return request({
    url: `/tms/testcase/import_script/`,
    method: 'post',
    data: data
  })
}

// 导出脚本
export function exportScript(data) {
  return request({
    url: `/tms/testcase/export_script/`,
    method: 'post',
    data: data
  })
}