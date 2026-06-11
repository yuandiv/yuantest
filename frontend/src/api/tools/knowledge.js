import request from '@/utils/request'

const baseUrl = '/tools/knowledge/'

// ============ 知识库 CRUD ============

export function listKnowledgeBases(query) {
  return request({
    url: baseUrl + 'bases/',
    method: 'get',
    params: query,
  })
}

export function getKnowledgeBase(id) {
  return request({
    url: baseUrl + 'bases/' + id + '/',
    method: 'get',
  })
}

export function addKnowledgeBase(data) {
  return request({
    url: baseUrl + 'bases/',
    method: 'post',
    data: data,
  })
}

export function updateKnowledgeBase(id, data) {
  return request({
    url: baseUrl + 'bases/' + id + '/',
    method: 'put',
    data: data,
  })
}

export function deleteKnowledgeBase(id) {
  return request({
    url: baseUrl + 'bases/' + id + '/',
    method: 'delete',
  })
}

export function getKnowledgeBaseStats(id) {
  return request({
    url: baseUrl + 'bases/' + id + '/stats/',
    method: 'get',
  })
}

// ============ 知识库文档管理 ============

export function listKnowledgeDocuments(query) {
  return request({
    url: baseUrl + 'documents/',
    method: 'get',
    params: query,
  })
}

export function deleteKnowledgeDocument(id) {
  return request({
    url: baseUrl + 'documents/' + id + '/',
    method: 'delete',
  })
}

export function reprocessDocument(id) {
  return request({
    url: baseUrl + 'documents/' + id + '/reprocess/',
    method: 'post',
  })
}

export function addFromOnline(data) {
  return request({
    url: baseUrl + 'documents/add_from_online/',
    method: 'post',
    data: data,
  })
}

export function addFromOffline(data) {
  return request({
    url: baseUrl + 'documents/add_from_offline/',
    method: 'post',
    data: data,
  })
}

export function addFromUrl(data) {
  return request({
    url: baseUrl + 'documents/add_from_url/',
    method: 'post',
    data: data,
  })
}

export function addFromText(data) {
  return request({
    url: baseUrl + 'documents/add_from_text/',
    method: 'post',
    data: data,
  })
}

// ============ 文档分块 ============

export function listDocumentChunks(query) {
  return request({
    url: baseUrl + 'chunks/',
    method: 'get',
    params: query,
  })
}

// ============ 知识库搜索 ============

export function searchKnowledge(data) {
  return request({
    url: baseUrl + 'search/',
    method: 'post',
    data: data,
  })
}

// ============ 嵌入测试 ============

export function testEmbedding(data) {
  return request({
    url: baseUrl + 'embedding/test/',
    method: 'post',
    data: data,
  })
}

// ============ 知识库-智能体关联 ============

export function listAgentBindings(query) {
  return request({
    url: baseUrl + 'agent_bindings/',
    method: 'get',
    params: query,
  })
}

export function addAgentBinding(data) {
  return request({
    url: baseUrl + 'agent_bindings/',
    method: 'post',
    data: data,
  })
}

export function updateAgentBinding(id, data) {
  return request({
    url: baseUrl + 'agent_bindings/' + id + '/',
    method: 'put',
    data: data,
  })
}

export function deleteAgentBinding(id) {
  return request({
    url: baseUrl + 'agent_bindings/' + id + '/',
    method: 'delete',
  })
}

// ============ API 文档导入 ============

export function ingestApiDocs(data) {
  return request({
    url: baseUrl + 'ingest_api_docs/',
    method: 'post',
    data: data,
  })
}
