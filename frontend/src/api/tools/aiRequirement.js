import { getToken, tokenKey } from '@/utils/auth'
import request from '@/utils/request'

const BASE_API = import.meta.env.VITE_APP_BASE_API

/**
 * 智能导入-解析阶段（SSE 流式）
 * @param {FormData} formData - 包含 file, product_id, config, options
 * @param {Function} onMessage - 收到消息回调
 * @param {Function} onDone - 完成回调
 * @param {Function} onError - 错误回调
 * @returns {Object} - { controller }
 */
export function smartImportParse(formData, onMessage, onDone, onError) {
  const controller = new AbortController()

  const token = getToken(tokenKey.access)
  const headers = {}
  if (token) {
    headers['Authorization'] = `Bearer ${token}`
  }
  // 不设置 Content-Type，让浏览器自动设置 multipart/form-data boundary

  fetch(`${BASE_API}/tools/ai/requirement_import/`, {
    method: 'POST',
    headers,
    body: formData,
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

      // 处理剩余 buffer
      if (buffer.trim()) {
        const trimmed = buffer.trim()
        if (trimmed.startsWith('data: ')) {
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
 * 智能导入-确认阶段（普通 JSON）
 * @param {Object} data - { preview_token, requirements, duplicate_actions }
 * @returns {Promise}
 */
export function smartImportConfirm(data) {
  return request({
    url: '/tools/ai/requirement_import/',
    method: 'post',
    data: { ...data, action: 'confirm' },
  })
}

/**
 * 需求智能分析（SSE 流式）
 * @param {Object} data - { requirement_ids, product_id, analysis_types, config }
 * @param {Function} onMessage - 收到消息回调
 * @param {Function} onDone - 完成回调
 * @param {Function} onError - 错误回调
 * @returns {Object} - { controller }
 */
export function smartAnalysis(data, onMessage, onDone, onError) {
  const controller = new AbortController()

  const token = getToken(tokenKey.access)
  const headers = {
    'Content-Type': 'application/json',
  }
  if (token) {
    headers['Authorization'] = `Bearer ${token}`
  }

  fetch(`${BASE_API}/tools/ai/requirement_analysis/`, {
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
