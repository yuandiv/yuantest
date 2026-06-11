import request from '@/utils/request'

const urlPrefix = '/pms/requirement/analysis/'
const feedbackUrlPrefix = '/pms/requirement/analysis_feedback/'

// 查询分析记录列表
export function listAnalysis(query) {
  return request({
    url: urlPrefix,
    method: 'get',
    params: query,
  })
}

// 查询分析记录详情
export function getAnalysis(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'get',
  })
}

// 新增分析反馈
export function addFeedback(data) {
  return request({
    url: feedbackUrlPrefix,
    method: 'post',
    data: data,
  })
}

// 更新分析反馈
export function updateFeedback(id, data) {
  return request({
    url: feedbackUrlPrefix + id + '/',
    method: 'put',
    data: data,
  })
}
