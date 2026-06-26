<template>
  <div class="ai-setting-panel ai-kb-layout">
    <!-- 顶部操作栏 -->
    <div class="ai-setting-panel-header">
      <h3>知识库</h3>
    </div>

    <!-- 左右两栏 -->
    <div class="ai-kb-split">
      <!-- 左侧：知识库列表 -->
      <div class="ai-kb-list-panel">
        <div class="ai-kb-list-title">
          <span>知识库列表</span>
          <span class="ai-kb-list-add-btn" @click="emit('add-kb')">
            <el-icon :size="16"><Plus /></el-icon>
          </span>
        </div>
        <div v-if="knowledgeBases.length === 0" class="ai-kb-list-empty">暂无知识库</div>
        <div v-else class="ai-kb-list-items">
          <div v-for="kb in knowledgeBases" :key="kb.id"
            class="ai-kb-list-item"
            :class="{ 'is-active': currentKb && currentKb.id === kb.id }"
            @click="selectKb(kb)">
            <div class="ai-kb-list-item-name">
              <el-icon :size="14"><Collection /></el-icon>
              <span>{{ kb.name }}</span>
            </div>
            <span class="ai-kb-list-item-edit" @click.stop="emit('edit-kb', kb)"><el-icon :size="12"><Edit /></el-icon></span>
            <span class="ai-kb-list-item-del" @click.stop="deleteKb(kb)"><el-icon :size="12"><Delete /></el-icon></span>
          </div>
        </div>
      </div>

      <!-- 右侧：知识库详情 -->
      <div class="ai-kb-detail-panel">
        <div v-if="!currentKb" class="ai-kb-detail-empty">
          <el-icon :size="28"><Collection /></el-icon>
          <span>请选择一个知识库查看详情</span>
        </div>
        <template v-else>
          <!-- 知识库基本信息 -->
          <div class="ai-kb-detail-header">
            <div class="ai-kb-detail-title">{{ currentKb.name }}</div>
            <div class="ai-kb-detail-actions">
              <el-dropdown trigger="click" @command="handleDropdown">
                <el-button size="small">
                  <el-icon :size="12" style="margin-right: 4px"><Plus /></el-icon>添加
                </el-button>
                <template #dropdown>
                  <el-dropdown-menu>
                    <el-dropdown-item command="url">从 URL 添加</el-dropdown-item>
                    <el-dropdown-item command="text">从文本添加</el-dropdown-item>
                    <el-dropdown-item command="file">从文件添加</el-dropdown-item>
                  </el-dropdown-menu>
                </template>
              </el-dropdown>
            </div>
            <div v-if="currentKb.description" class="ai-kb-detail-desc">{{ currentKb.description }}</div>
            <div v-if="getKbAgentNames(currentKb.id).length" class="ai-kb-agent-tags">
              <span v-for="name in getKbAgentNames(currentKb.id)" :key="name" class="ai-kb-agent-tag">{{ name }}</span>
            </div>
          </div>

          <!-- 文档列表 -->
          <div class="ai-kb-doc-section">
            <div class="ai-kb-doc-section-title">
              文档列表
              <span class="ai-kb-doc-count">{{ currentKb.doc_count || 0 }} 个文档</span>
            </div>
            <div v-if="kbDocsLoading" class="ai-kb-doc-loading">
              <el-icon :size="16" class="is-loading"><Loading /></el-icon> 加载中...
            </div>
            <div v-else-if="!kbDocs[currentKb.id] || kbDocs[currentKb.id].length === 0" class="ai-kb-doc-empty">
              <el-icon :size="16"><FolderDelete /></el-icon> 暂无文档
            </div>
            <div v-else class="ai-kb-doc-items">
              <div class="ai-kb-doc-header">
                <span class="ai-kb-doc-h-name">文档名称</span>
                <span class="ai-kb-doc-h-source">来源</span>
                <span class="ai-kb-doc-h-status">状态</span>
                <span class="ai-kb-doc-h-size">大小</span>
                <span class="ai-kb-doc-h-time">添加时间</span>
                <span class="ai-kb-doc-h-action">操作</span>
              </div>
              <div v-for="doc in kbDocs[currentKb.id]" :key="doc.id" class="ai-kb-doc-item">
                <span class="ai-kb-doc-item-name" :title="doc.title">
                  <el-icon :size="14" class="ai-kb-doc-type-icon" :class="'is-' + doc.source_type">
                    <Link v-if="doc.source_type === 'url'" /><Document v-else-if="doc.source_type === 'text'" /><UploadFilled v-else />
                  </el-icon>
                  {{ doc.title || '未命名' }}
                </span>
                <span class="ai-kb-doc-item-source">
                  <span class="ai-kb-doc-tag" :class="'is-' + doc.source_type">{{ sourceTypeLabel(doc.source_type) }}</span>
                </span>
                <span class="ai-kb-doc-item-status">
                  <span class="ai-kb-doc-tag" :class="'is-status-' + doc.status">{{ statusLabel(doc.status) }}</span>
                </span>
                <span class="ai-kb-doc-item-size">{{ (doc.word_count || 0) > 1000 ? (doc.word_count / 1000).toFixed(1) + 'k' : (doc.word_count || 0) + '' }} 字</span>
                <span class="ai-kb-doc-item-time">{{ formatTime(doc.create_time) }}</span>
                <span class="ai-kb-doc-item-action">
                  <el-tooltip content="重新处理" placement="top">
                    <el-button size="small" text @click="reprocessDoc(doc)" :disabled="doc.status === 'processing'" :icon="Refresh" />
                  </el-tooltip>
                  <el-tooltip content="删除" placement="top">
                    <span class="ai-mcp-card-delete" @click="deleteDoc(doc)"><el-icon :size="14"><Delete /></el-icon></span>
                  </el-tooltip>
                </span>
              </div>
            </div>
          </div>

          <!-- 嵌入模型信息 -->
          <div class="ai-kb-model-info">
            <el-icon :size="14"><Monitor /></el-icon>
            <span>嵌入模型: <strong>{{ getEmbeddingModelName(currentKb) || '未配置' }}</strong></span>
          </div>
        </template>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, watch } from 'vue'
import { ElMessageBox, ElMessage } from 'element-plus'
import { listKnowledgeDocuments, deleteKnowledgeDocument, reprocessDocument, addKnowledgeBase, deleteKnowledgeBase, addFromUrl, addFromText, addFromFile } from '@/api/tools/knowledge'

const props = defineProps({
  knowledgeBases: { type: Array, default: () => [] },
  agentBindings: { type: Array, default: () => [] },
  agentConfigs: { type: Array, default: () => [] },
  embeddingModels: { type: Array, default: () => [] },
})
const emit = defineEmits(['refresh', 'toggle-kb-agent', 'add-kb', 'edit-kb', 'add-url', 'add-text', 'add-file'])

const currentKb = ref(null)
const kbDocs = ref({})
const kbDocsLoading = ref(false)

function sourceTypeLabel(t) { return { url: '网页', text: '文本', file: '文件' }[t] || t }
function statusLabel(s) { return { processing: '处理中', completed: '已完成', failed: '处理失败' }[s] || s }
function formatTime(t) {
  if (!t) return '-'
  const d = new Date(t)
  const pad = n => String(n).padStart(2, '0')
  return `${d.getFullYear()}-${pad(d.getMonth()+1)}-${pad(d.getDate())} ${pad(d.getHours())}:${pad(d.getMinutes())}`
}

function getKbAgentNames(kbId) {
  return props.agentBindings.filter(b => String(b.knowledge_base) === String(kbId)).map(b => {
    const a = props.agentConfigs.find(x => x.id === b.agent_config)
    return a ? a.name : '未知'
  })
}

function getEmbeddingModelName(kb) {
  if (!kb || !kb.embedding_model_config) return '未配置'
  const found = props.embeddingModels.find(m => m.id === kb.embedding_model_config)
  return found ? found.name : '未知模型'
}

function handleDropdown(cmd) {
  if (cmd === 'url') emit('add-url', currentKb.value?.id)
  else if (cmd === 'text') emit('add-text', currentKb.value?.id)
  else if (cmd === 'file') emit('add-file', currentKb.value?.id)
}

// 选中知识库时加载文档
async function selectKb(kb) {
  currentKb.value = kb
  kbDocsLoading.value = true
  try {
    const res = await listKnowledgeDocuments({ knowledge_base: kb.id })
    kbDocs.value[kb.id] = res.data || []
  } catch (e) { /* ignore */ }
  finally { kbDocsLoading.value = false }
}

// 知识库列表更新时，如果当前选中的 KB 还在列表中则保持，否则清空
watch(() => props.knowledgeBases, (list) => {
  if (currentKb.value) {
    const updated = list.find(kb => kb.id === currentKb.value.id)
    if (updated) {
      // KB 仍在列表中，刷新文档列表
      selectKb(updated)
    } else {
      currentKb.value = null
    }
  }
  // 默认选中第一个
  if (list.length > 0 && !currentKb.value) {
    selectKb(list[0])
  }
}, { immediate: true })

async function deleteKb(kb) {
  try {
    const { proxy } = getCurrentInstance()
    await proxy.$modal.confirm(`确认删除知识库"${kb.name}"？关联的文档和向量将一并删除。`)
    await deleteKnowledgeBase(kb.id)
    if (currentKb.value && currentKb.value.id === kb.id) currentKb.value = null
    emit('refresh')
  } catch (e) { /* user cancel */ }
}

async function deleteDoc(doc) {
  try {
    await ElMessageBox.confirm(`确认删除文档"${doc.title}"？`, '确认', { confirmButtonText: '确定', cancelButtonText: '取消', type: 'warning' })
    await deleteKnowledgeDocument(doc.id)
    ElMessage.success('文档已删除')
    emit('refresh')
  } catch (e) {
    if (e !== 'cancel') {
      ElMessage.error('删除失败: ' + (e.message || '未知错误'))
    }
  }
}

async function reprocessDoc(doc) {
  const { proxy } = getCurrentInstance()
  try {
    const res = await reprocessDocument(doc.id)
    if (res.code === 2000) {
      proxy.$modal.msgSuccess('已提交重新处理')
      if (currentKb.value) {
        const r = await listKnowledgeDocuments({ knowledge_base: currentKb.value.id })
        kbDocs.value[currentKb.value.id] = r.data || []
      }
    }
  } catch (e) { /* ignore */ }
}

import { getCurrentInstance } from 'vue'
</script>
