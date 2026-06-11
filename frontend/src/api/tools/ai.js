import { getToken, tokenKey } from '@/utils/auth'
import request from '@/utils/request'

const BASE_API = import.meta.env.VITE_APP_BASE_API
const urlPrefix = '/tools/ai/conversations/'
const mcpUrlPrefix = '/tools/ai/mcp_configs/'

/**
 * AI 对话接口（流式）
 * 使用原生 fetch 调用后端 SSE 端点，不走 axios
 * @param {Object} data - { messages: [], config: {}, conversation_id?: string, agent_type?: string }
 * @param {Function} onMessage - 收到消息回调
 * @param {Function} onDone - 完成回调
 * @param {Function} onError - 错误回调
 * @returns {Object} - { controller, getConversationId }
 */
export function chatStream(data, onMessage, onDone, onError) {
  const controller = new AbortController()
  let conversationId = data.conversation_id || null

  const token = getToken(tokenKey.access)
  const headers = {
    'Content-Type': 'application/json',
  }
  if (token) {
    headers['Authorization'] = `Bearer ${token}`
  }

  fetch(`${BASE_API}/tools/ai/chat/`, {
    method: 'POST',
    headers,
    body: JSON.stringify(data),
    signal: controller.signal,
  })
    .then(async (response) => {
      if (!response.ok) {
        const text = await response.text()
        let msg = `请求失败: ${response.status}`
        try {
          const errData = JSON.parse(text)
          msg = errData.msg || errData.detail || msg
        } catch (e) {
          // ignore
        }
        onError && onError(msg)
        return
      }

      // 从响应头获取 conversation_id
      const respConversationId = response.headers.get('X-Conversation-Id')
      if (respConversationId) {
        conversationId = respConversationId
      }

      const reader = response.body.getReader()
      const decoder = new TextDecoder()
      let buffer = ''

      while (true) {
        const { done, value } = await reader.read()
        if (done) break

        buffer += decoder.decode(value, { stream: true })
        const lines = buffer.split('\n')
        buffer = lines.pop() || ''

        for (const line of lines) {
          const trimmed = line.trim()
          if (!trimmed || !trimmed.startsWith('data: ')) continue

          const dataStr = trimmed.slice(6)
          try {
            const parsed = JSON.parse(dataStr)
            onMessage && onMessage(parsed)
          } catch (e) {
            // ignore parse errors
          }
        }
      }

      // 处理剩余 buffer
      if (buffer.trim()) {
        const trimmed = buffer.trim()
        if (trimmed.startsWith('data: ')) {
          const dataStr = trimmed.slice(6)
          try {
            const parsed = JSON.parse(dataStr)
            onMessage && onMessage(parsed)
          } catch (e) {
            // ignore
          }
        }
      }

      onDone && onDone(conversationId)
    })
    .catch((err) => {
      if (err.name === 'AbortError') return
      onError && onError(err.message || '网络请求失败')
    })

  return {
    controller,
    getConversationId: () => conversationId,
  }
}

// 查询对话列表
export function listConversations(query) {
  return request({
    url: urlPrefix,
    method: 'get',
    params: query,
  })
}

// 查询对话详情（含消息）
export function getConversation(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'get',
  })
}

// 新增对话
export function addConversation(data) {
  return request({
    url: urlPrefix,
    method: 'post',
    data: data,
  })
}

// 删除对话
export function delConversation(id) {
  return request({
    url: urlPrefix + id + '/',
    method: 'delete',
  })
}

// 测试AI连接
export function testConnection(data) {
  return request({
    url: '/tools/ai/test_connection/',
    method: 'post',
    data: data,
  })
}

// 获取可用智能体列表
export function listAgents() {
  return request({
    url: '/tools/ai/agents/',
    method: 'get',
  })
}

/**
 * 测试规划接口（流式）
 */
export function generateTestPlan(data, onMessage, onDone, onError) {
  const controller = new AbortController()

  const token = getToken(tokenKey.access)
  const headers = {
    'Content-Type': 'application/json',
  }
  if (token) {
    headers['Authorization'] = `Bearer ${token}`
  }

  fetch(`${BASE_API}/tools/ai/test_plan/`, {
    method: 'POST',
    headers,
    body: JSON.stringify(data),
    signal: controller.signal,
  })
    .then(async (response) => {
      if (!response.ok) {
        const text = await response.text()
        let msg = `请求失败: ${response.status}`
        try {
          const errData = JSON.parse(text)
          msg = errData.msg || errData.detail || msg
        } catch (e) {}
        onError && onError(msg)
        return
      }

      const reader = response.body.getReader()
      const decoder = new TextDecoder()
      let buffer = ''

      while (true) {
        const { done, value } = await reader.read()
        if (done) break

        buffer += decoder.decode(value, { stream: true })
        const lines = buffer.split('\n')
        buffer = lines.pop() || ''

        for (const line of lines) {
          const trimmed = line.trim()
          if (!trimmed || !trimmed.startsWith('data: ')) continue
          const dataStr = trimmed.slice(6)
          try {
            const parsed = JSON.parse(dataStr)
            onMessage && onMessage(parsed)
          } catch (e) {}
        }
      }

      onDone && onDone()
    })
    .catch((err) => {
      if (err.name === 'AbortError') return
      onError && onError(err.message || '网络请求失败')
    })

  return { controller }
}

/**
 * 缺陷分析接口（流式）
 */
export function analyzeBugs(data, onMessage, onDone, onError) {
  const controller = new AbortController()

  const token = getToken(tokenKey.access)
  const headers = {
    'Content-Type': 'application/json',
  }
  if (token) {
    headers['Authorization'] = `Bearer ${token}`
  }

  fetch(`${BASE_API}/tools/ai/bug_analysis/`, {
    method: 'POST',
    headers,
    body: JSON.stringify(data),
    signal: controller.signal,
  })
    .then(async (response) => {
      if (!response.ok) {
        const text = await response.text()
        let msg = `请求失败: ${response.status}`
        try {
          const errData = JSON.parse(text)
          msg = errData.msg || errData.detail || msg
        } catch (e) {}
        onError && onError(msg)
        return
      }

      const reader = response.body.getReader()
      const decoder = new TextDecoder()
      let buffer = ''

      while (true) {
        const { done, value } = await reader.read()
        if (done) break

        buffer += decoder.decode(value, { stream: true })
        const lines = buffer.split('\n')
        buffer = lines.pop() || ''

        for (const line of lines) {
          const trimmed = line.trim()
          if (!trimmed || !trimmed.startsWith('data: ')) continue
          const dataStr = trimmed.slice(6)
          try {
            const parsed = JSON.parse(dataStr)
            onMessage && onMessage(parsed)
          } catch (e) {}
        }
      }

      onDone && onDone()
    })
    .catch((err) => {
      if (err.name === 'AbortError') return
      onError && onError(err.message || '网络请求失败')
    })

  return { controller }
}

/**
 * AI脚本生成接口（流式）
 */
export function generateScript(data, onMessage, onDone, onError) {
  const controller = new AbortController()

  const token = getToken(tokenKey.access)
  const headers = {
    'Content-Type': 'application/json',
  }
  if (token) {
    headers['Authorization'] = `Bearer ${token}`
  }

  fetch(`${BASE_API}/tools/ai/generate_script/`, {
    method: 'POST',
    headers,
    body: JSON.stringify(data),
    signal: controller.signal,
  })
    .then(async (response) => {
      if (!response.ok) {
        const text = await response.text()
        let msg = `请求失败: ${response.status}`
        try {
          const errData = JSON.parse(text)
          msg = errData.msg || errData.detail || msg
        } catch (e) {}
        onError && onError(msg)
        return
      }

      const reader = response.body.getReader()
      const decoder = new TextDecoder()
      let buffer = ''

      while (true) {
        const { done, value } = await reader.read()
        if (done) break

        buffer += decoder.decode(value, { stream: true })
        const lines = buffer.split('\n')
        buffer = lines.pop() || ''

        for (const line of lines) {
          const trimmed = line.trim()
          if (!trimmed || !trimmed.startsWith('data: ')) continue
          const dataStr = trimmed.slice(6)
          try {
            const parsed = JSON.parse(dataStr)
            onMessage && onMessage(parsed)
          } catch (e) {}
        }
      }

      onDone && onDone()
    })
    .catch((err) => {
      if (err.name === 'AbortError') return
      onError && onError(err.message || '网络请求失败')
    })

  return { controller }
}

// ============ MCP 配置 CRUD ============

export function listMCPConfigs(query) {
  return request({
    url: mcpUrlPrefix,
    method: 'get',
    params: query,
  })
}

export function getMCPConfig(id) {
  return request({
    url: mcpUrlPrefix + id + '/',
    method: 'get',
  })
}

export function addMCPConfig(data) {
  return request({
    url: mcpUrlPrefix,
    method: 'post',
    data: data,
  })
}

export function updateMCPConfig(id, data) {
  return request({
    url: mcpUrlPrefix + id + '/',
    method: 'put',
    data: data,
  })
}

export function delMCPConfig(id) {
  return request({
    url: mcpUrlPrefix + id + '/',
    method: 'delete',
  })
}

// MCP 状态查询
export function getMCPStatus() {
  return request({
    url: '/tools/ai/mcp_status/',
    method: 'get',
  })
}

// MCP 预设
export function getMCPPresets() {
  return request({
    url: '/tools/ai/mcp_presets/',
    method: 'get',
  })
}

export function addMCPPreset(name) {
  return request({
    url: '/tools/ai/mcp_presets/',
    method: 'post',
    data: { name },
  })
}

// MCP JSON 批量导入
export function importMCPJson(data) {
  return request({
    url: '/tools/ai/mcp_configs/import_json/',
    method: 'post',
    data: data,
  })
}

// ============ 智能体配置 CRUD ============

const agentConfigUrlPrefix = '/tools/ai/agent_configs/'

export function listAgentConfigs(query) {
  return request({
    url: agentConfigUrlPrefix,
    method: 'get',
    params: query,
  })
}

export function getAgentConfig(id) {
  return request({
    url: agentConfigUrlPrefix + id + '/',
    method: 'get',
  })
}

export function updateAgentConfig(id, data) {
  return request({
    url: agentConfigUrlPrefix + id + '/',
    method: 'put',
    data: data,
  })
}

// ============ Skill 配置 CRUD ============

const skillConfigUrlPrefix = '/tools/ai/skill_configs/'

export function listSkillConfigs(query) {
  return request({
    url: skillConfigUrlPrefix,
    method: 'get',
    params: query,
  })
}

export function getSkillConfig(id) {
  return request({
    url: skillConfigUrlPrefix + id + '/',
    method: 'get',
  })
}

export function addSkillConfig(data) {
  return request({
    url: skillConfigUrlPrefix,
    method: 'post',
    data: data,
  })
}

export function updateSkillConfig(id, data) {
  return request({
    url: skillConfigUrlPrefix + id + '/',
    method: 'put',
    data: data,
  })
}

export function deleteSkillConfig(id) {
  return request({
    url: skillConfigUrlPrefix + id + '/',
    method: 'delete',
  })
}

// ============ 质量标准 ============

export function getQualityStandard() {
  return request({
    url: '/tools/ai/quality-standard/',
    method: 'get',
  })
}

export function updateQualityStandard(data) {
  return request({
    url: '/tools/ai/quality-standard/',
    method: 'put',
    data: data,
  })
}

export function resetQualityStandard() {
  return request({
    url: '/tools/ai/quality-standard/',
    method: 'post',
  })
}

// ============ 测试设计生成（流式） ============

export function generateDesign(data, onMessage, onDone, onError) {
  const controller = new AbortController()

  const token = getToken(tokenKey.access)
  const headers = {
    'Content-Type': 'application/json',
  }
  if (token) {
    headers['Authorization'] = `Bearer ${token}`
  }

  fetch(`${BASE_API}/tools/ai/generate-design/`, {
    method: 'POST',
    headers,
    body: JSON.stringify(data),
    signal: controller.signal,
  })
    .then(async (response) => {
      if (!response.ok) {
        const text = await response.text()
        let msg = `请求失败: ${response.status}`
        try {
          const errData = JSON.parse(text)
          msg = errData.msg || errData.detail || msg
        } catch (e) {}
        onError && onError(msg)
        return
      }

      const reader = response.body.getReader()
      const decoder = new TextDecoder()
      let buffer = ''

      while (true) {
        const { done, value } = await reader.read()
        if (done) break

        buffer += decoder.decode(value, { stream: true })
        const lines = buffer.split('\n')
        buffer = lines.pop() || ''

        for (const line of lines) {
          const trimmed = line.trim()
          if (!trimmed || !trimmed.startsWith('data: ')) continue
          const dataStr = trimmed.slice(6)
          try {
            const parsed = JSON.parse(dataStr)
            onMessage && onMessage(parsed)
          } catch (e) {}
        }
      }

      onDone && onDone()
    })
    .catch((err) => {
      if (err.name === 'AbortError') return
      onError && onError(err.message || '网络请求失败')
    })

  return { controller }
}

// ============ 测试用例生成（流式） ============

export function generateCases(data, onMessage, onDone, onError) {
  const controller = new AbortController()

  const token = getToken(tokenKey.access)
  const headers = {
    'Content-Type': 'application/json',
  }
  if (token) {
    headers['Authorization'] = `Bearer ${token}`
  }

  fetch(`${BASE_API}/tools/ai/generate-cases/`, {
    method: 'POST',
    headers,
    body: JSON.stringify(data),
    signal: controller.signal,
  })
    .then(async (response) => {
      if (!response.ok) {
        const text = await response.text()
        let msg = `请求失败: ${response.status}`
        try {
          const errData = JSON.parse(text)
          msg = errData.msg || errData.detail || msg
        } catch (e) {}
        onError && onError(msg)
        return
      }

      const reader = response.body.getReader()
      const decoder = new TextDecoder()
      let buffer = ''

      while (true) {
        const { done, value } = await reader.read()
        if (done) break

        buffer += decoder.decode(value, { stream: true })
        const lines = buffer.split('\n')
        buffer = lines.pop() || ''

        for (const line of lines) {
          const trimmed = line.trim()
          if (!trimmed || !trimmed.startsWith('data: ')) continue
          const dataStr = trimmed.slice(6)
          try {
            const parsed = JSON.parse(dataStr)
            onMessage && onMessage(parsed)
          } catch (e) {}
        }
      }

      onDone && onDone()
    })
    .catch((err) => {
      if (err.name === 'AbortError') return
      onError && onError(err.message || '网络请求失败')
    })

  return { controller }
}

// ============ 用例评估 ============

export function evaluateCases(designId) {
  return request({
    url: '/tools/ai/evaluate-cases/',
    method: 'post',
    data: { design_id: designId },
  })
}
