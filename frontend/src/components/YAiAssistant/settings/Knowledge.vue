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
                  <el-icon :size="12" style="margin-right: 4px"><Plus /></el-icon>添加文档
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

          <!-- 详情标签页 -->
          <el-tabs v-model="activeTab" class="ai-kb-tabs">
            <!-- 文档管理 -->
            <el-tab-pane label="文档管理" name="documents">
              <div class="ai-kb-doc-section">
                <div class="ai-kb-doc-section-title">
                  文档列表
                  <span class="ai-kb-doc-count">{{ currentKb.doc_count || 0 }} 个文档</span>
                  <el-button size="small" text @click="refreshDocs" style="margin-left: auto"><el-icon :size="12"><Refresh /></el-icon>刷新</el-button>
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
                    <span class="ai-kb-doc-h-chunks">分块</span>
                    <span class="ai-kb-doc-h-size">大小</span>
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
                    <span class="ai-kb-doc-item-chunks">{{ doc.chunk_count || 0 }}</span>
                    <span class="ai-kb-doc-item-size">{{ formatWordCount(doc.word_count) }}</span>
                    <span class="ai-kb-doc-item-action">
                      <el-tooltip content="重新处理" placement="top">
                        <el-button size="small" text @click="reprocessDoc(doc)" :disabled="doc.status === 'processing'"><el-icon :size="14"><Refresh /></el-icon></el-button>
                      </el-tooltip>
                      <el-tooltip content="删除" placement="top">
                        <span class="ai-mcp-card-delete" @click="deleteDoc(doc)"><el-icon :size="14"><Delete /></el-icon></span>
                      </el-tooltip>
                    </span>
                  </div>
                </div>
              </div>
            </el-tab-pane>

            <!-- 搜索测试 -->
            <el-tab-pane label="搜索测试" name="search">
              <div class="ai-kb-search-panel">
                <el-input v-model="searchQuery" placeholder="输入查询内容测试检索效果" @keyup.enter="handleSearch">
                  <template #append>
                    <el-button @click="handleSearch" :loading="searchLoading">搜索</el-button>
                  </template>
                </el-input>
                <div v-if="searchResults.length" class="ai-kb-search-results">
                  <div v-for="(result, idx) in searchResults" :key="idx" class="ai-kb-search-item">
                    <div class="ai-kb-search-header">
                      <span class="ai-kb-search-title">{{ result.metadata?.title || '未知来源' }}</span>
                      <el-tag size="small" type="success">相关度: {{ (result.score * 100).toFixed(1) }}%</el-tag>
                    </div>
                    <div class="ai-kb-search-content">{{ result.content }}</div>
                  </div>
                </div>
                <div v-else-if="searchSearched" class="ai-kb-search-empty">
                  <el-icon :size="16"><Search /></el-icon> 未找到相关内容
                </div>
              </div>
            </el-tab-pane>

            <!-- 设置 -->
            <el-tab-pane label="设置" name="settings">
              <el-form :model="settingsForm" label-width="100px" class="ai-kb-settings-form">
                <el-divider content-position="left">嵌入模型</el-divider>
                <el-form-item label="嵌入模型">
                  <el-select v-model="settingsForm.embedding_model_config" placeholder="选择嵌入模型" clearable style="width: 100%">
                    <el-option v-for="m in embeddingModels" :key="m.id" :label="m.name" :value="m.id">
                      <span>{{ m.name }}</span>
                      <span class="ai-form-option-tip"> — {{ m.model_name }}</span>
                    </el-option>
                  </el-select>
                  <div class="ai-form-tip">在"模型"标签页中统一管理嵌入模型配置</div>
                </el-form-item>

                <el-divider content-position="left">分块配置</el-divider>
                <el-form-item label="分块大小">
                  <el-input-number v-model="settingsForm.chunk_size" :min="100" :max="8000" :step="100" controls-position="right" />
                  <div class="ai-form-tip">每个文档分块的最大字符数</div>
                </el-form-item>
                <el-form-item label="分块重叠">
                  <el-input-number v-model="settingsForm.chunk_overlap" :min="0" :max="500" controls-position="right" />
                  <div class="ai-form-tip">相邻分块的重叠字符数，提高检索连续性</div>
                </el-form-item>

                <el-divider content-position="left">检索配置</el-divider>
                <el-form-item label="相似性阈值">
                  <el-slider v-model="settingsForm.similarity_threshold" :min="0" :max="1" :step="0.05" show-input />
                  <div class="ai-form-tip">低于此阈值的结果将被过滤</div>
                </el-form-item>
                <el-form-item label="返回文档数">
                  <el-input-number v-model="settingsForm.top_k" :min="1" :max="20" controls-position="right" />
                </el-form-item>

                <el-form-item>
                  <el-button type="primary" @click="saveSettings">保存设置</el-button>
                  <el-button @click="testEmbeddingConn" :loading="embeddingTestLoading">测试嵌入连接</el-button>
                </el-form-item>
              </el-form>
              <div v-if="embeddingTestResult" class="ai-test-result" :class="embeddingTestResult.success ? 'is-success' : 'is-error'">
                <el-icon :size="16"><SuccessFilled v-if="embeddingTestResult.success" /><CircleCloseFilled v-else /></el-icon>
                {{ embeddingTestResult.message }}
              </div>
            </el-tab-pane>

            <!-- 智能体关联 -->
            <el-tab-pane label="智能体关联" name="bindings">
              <div class="ai-kb-bindings-section">
                <div class="ai-kb-bindings-header">
                  <span>已关联的智能体</span>
                  <el-button size="small" @click="showAddBinding = true"><el-icon :size="12"><Plus /></el-icon>关联智能体</el-button>
                </div>
                <div v-if="kbBindings.length === 0" class="ai-kb-bindings-empty">暂无关联的智能体</div>
                <div v-else class="ai-kb-bindings-list">
                  <div v-for="binding in kbBindings" :key="binding.id" class="ai-kb-binding-item">
                    <div class="ai-kb-binding-info">
                      <span class="ai-kb-binding-name">{{ binding.agent_name || getAgentName(binding.agent_config) }}</span>
                      <span class="ai-kb-doc-tag" :class="'is-mode-' + binding.search_mode">{{ searchModeMap[binding.search_mode] }}</span>
                      <span v-if="binding.priority > 0" class="ai-kb-binding-priority">优先级: {{ binding.priority }}</span>
                    </div>
                    <span class="ai-mcp-card-delete" @click="removeBinding(binding)"><el-icon :size="14"><Delete /></el-icon></span>
                  </div>
                </div>
              </div>
            </el-tab-pane>
          </el-tabs>
        </template>
      </div>
    </div>

    <!-- 添加智能体关联对话框 -->
    <el-dialog v-model="showAddBinding" title="关联智能体" width="400px" append-to-body>
      <el-form :model="bindingForm" label-width="90px" label-position="left">
        <el-form-item label="智能体">
          <el-select v-model="bindingForm.agent_config" placeholder="选择智能体" style="width: 100%">
            <el-option v-for="agent in agentConfigs" :key="agent.id" :label="agent.name" :value="agent.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="搜索模式">
          <el-select v-model="bindingForm.search_mode" style="width: 100%">
            <el-option label="自动" value="auto" />
            <el-option label="始终搜索" value="always" />
            <el-option label="不搜索" value="never" />
          </el-select>
        </el-form-item>
        <el-form-item label="优先级">
          <el-input-number v-model="bindingForm.priority" :min="0" :max="100" controls-position="right" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showAddBinding = false">取消</el-button>
        <el-button type="primary" @click="addBinding">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, watch, getCurrentInstance } from 'vue'
import { ElMessageBox, ElMessage } from 'element-plus'
import {
  listKnowledgeDocuments, deleteKnowledgeDocument, reprocessDocument,
  deleteKnowledgeBase, searchKnowledge, testEmbedding,
  listAgentBindings, addAgentBinding, deleteAgentBinding,
  updateKnowledgeBase
} from '@/api/tools/knowledge'

const props = defineProps({
  knowledgeBases: { type: Array, default: () => [] },
  agentBindings: { type: Array, default: () => [] },
  agentConfigs: { type: Array, default: () => [] },
  embeddingModels: { type: Array, default: () => [] },
})
const emit = defineEmits(['refresh', 'toggle-kb-agent', 'add-kb', 'edit-kb', 'add-url', 'add-text', 'add-file'])

const currentKb = ref(null)
const activeTab = ref('documents')
const kbDocs = ref({})
const kbDocsLoading = ref(false)

// 搜索测试
const searchQuery = ref('')
const searchResults = ref([])
const searchLoading = ref(false)
const searchSearched = ref(false)

// 设置
const settingsForm = ref({})
const embeddingTestLoading = ref(false)
const embeddingTestResult = ref(null)

// 智能体关联
const kbBindings = ref([])
const showAddBinding = ref(false)
const bindingForm = ref({ agent_config: '', search_mode: 'auto', priority: 0 })
const searchModeMap = { auto: '自动', always: '始终搜索', never: '不搜索' }

function sourceTypeLabel(t) { return { url: '网页', text: '文本', file: '文件' }[t] || t }
function statusLabel(s) { return { pending: '待处理', processing: '处理中', completed: '已完成', failed: '处理失败' }[s] || s }
function formatWordCount(w) { return (w || 0) > 1000 ? (w / 1000).toFixed(1) + 'k' : (w || 0) + ' 字' }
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

function getAgentName(agentId) {
  const a = props.agentConfigs.find(x => x.id === agentId)
  return a ? a.name : '未知'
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
  activeTab.value = 'documents'
  kbDocsLoading.value = true
  searchResults.value = []
  searchSearched.value = false
  embeddingTestResult.value = null
  // 初始化设置表单
  settingsForm.value = {
    embedding_model_config: kb.embedding_model_config || null,
    chunk_size: kb.chunk_size || 1000,
    chunk_overlap: kb.chunk_overlap || 20,
    similarity_threshold: kb.similarity_threshold || 0.25,
    top_k: kb.top_k || 4,
  }
  try {
    const res = await listKnowledgeDocuments({ knowledge_base: kb.id })
    kbDocs.value[kb.id] = res.data || []
  } catch (e) { /* ignore */ }
  finally { kbDocsLoading.value = false }
  // 加载智能体关联
  loadBindings()
}

async function refreshDocs() {
  if (!currentKb.value) return
  kbDocsLoading.value = true
  try {
    const res = await listKnowledgeDocuments({ knowledge_base: currentKb.value.id })
    kbDocs.value[currentKb.value.id] = res.data || []
  } catch (e) { /* ignore */ }
  finally { kbDocsLoading.value = false }
}

// 加载智能体关联
async function loadBindings() {
  if (!currentKb.value) return
  try {
    const res = await listAgentBindings({ knowledge_base: currentKb.value.id })
    kbBindings.value = res.data || []
  } catch (e) { /* ignore */ }
}

// 知识库列表更新时，如果当前选中的 KB 还在列表中则保持，否则清空
watch(() => props.knowledgeBases, (list) => {
  if (currentKb.value) {
    const updated = list.find(kb => kb.id === currentKb.value.id)
    if (updated) {
      selectKb(updated)
    } else {
      currentKb.value = null
    }
  }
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
    refreshDocs()
    emit('refresh')
  } catch (e) {
    if (e !== 'cancel') {
      ElMessage.error('删除失败: ' + (e.message || '未知错误'))
    }
  }
}

async function reprocessDoc(doc) {
  try {
    const res = await reprocessDocument(doc.id)
    if (res.code === 2000) {
      ElMessage.success('已提交重新处理')
      refreshDocs()
    }
  } catch (e) { /* ignore */ }
}

// 搜索测试
async function handleSearch() {
  if (!searchQuery.value.trim() || !currentKb.value) return
  searchLoading.value = true
  searchSearched.value = true
  try {
    const res = await searchKnowledge({
      query: searchQuery.value,
      knowledge_base_ids: [currentKb.value.id],
    })
    searchResults.value = res.data || []
  } catch (e) {
    searchResults.value = []
  } finally {
    searchLoading.value = false
  }
}

// 保存设置
async function saveSettings() {
  if (!currentKb.value) return
  try {
    const data = {
      name: currentKb.value.name,
      description: currentKb.value.description || '',
      embedding_model_config: settingsForm.value.embedding_model_config || null,
      chunk_size: settingsForm.value.chunk_size,
      chunk_overlap: settingsForm.value.chunk_overlap,
      similarity_threshold: settingsForm.value.similarity_threshold,
      top_k: settingsForm.value.top_k,
    }
    await updateKnowledgeBase(currentKb.value.id, data)
    ElMessage.success('设置已保存')
    emit('refresh')
  } catch (e) {
    ElMessage.error('保存失败')
  }
}

// 测试嵌入连接
async function testEmbeddingConn() {
  if (!settingsForm.value.embedding_model_config) {
    ElMessage.warning('请先选择嵌入模型')
    return
  }
  embeddingTestLoading.value = true
  embeddingTestResult.value = null
  try {
    const modelConfig = props.embeddingModels.find(m => m.id === settingsForm.value.embedding_model_config)
    if (!modelConfig) {
      embeddingTestResult.value = { success: false, message: '未找到嵌入模型配置' }
      return
    }
    const res = await testEmbedding({
      api_url: modelConfig.api_url,
      api_key: modelConfig.api_key,
      embedding_model: modelConfig.model_name,
      embedding_dimensions: modelConfig.max_tokens || 0,
    })
    if (res.code === 2000) {
      embeddingTestResult.value = { success: true, message: `连接成功，维度: ${res.data?.dimensions || '未知'}` }
    } else {
      embeddingTestResult.value = { success: false, message: res.msg || '连接失败' }
    }
  } catch (e) {
    embeddingTestResult.value = { success: false, message: '连接失败: ' + (e.message || '未知错误') }
  } finally {
    embeddingTestLoading.value = false
  }
}

// 添加智能体关联
async function addBinding() {
  if (!currentKb.value || !bindingForm.value.agent_config) return
  try {
    await addAgentBinding({
      knowledge_base: currentKb.value.id,
      agent_config: bindingForm.value.agent_config,
      search_mode: bindingForm.value.search_mode,
      priority: bindingForm.value.priority,
    })
    ElMessage.success('关联成功')
    showAddBinding.value = false
    bindingForm.value = { agent_config: '', search_mode: 'auto', priority: 0 }
    loadBindings()
    emit('refresh')
  } catch (e) {
    ElMessage.error('关联失败')
  }
}

// 删除智能体关联
async function removeBinding(binding) {
  try {
    await deleteAgentBinding(binding.id)
    ElMessage.success('已取消关联')
    loadBindings()
    emit('refresh')
  } catch (e) {
    ElMessage.error('取消关联失败')
  }
}
</script>

<style scoped>
.ai-kb-layout {
  display: flex;
  flex-direction: column;
  height: 100%;
}

.ai-kb-tabs {
  margin-top: 8px;
}

.ai-kb-tabs .el-tabs__header {
  margin-bottom: 12px;
}

/* 搜索测试 */
.ai-kb-search-panel {
  max-width: 600px;
}

.ai-kb-search-results {
  margin-top: 12px;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.ai-kb-search-item {
  padding: 10px 12px;
  border: 1px solid var(--el-border-color-lighter, #ebeef5);
  border-radius: 8px;
}

.ai-kb-search-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 6px;
}

.ai-kb-search-title {
  font-weight: 500;
  font-size: 13px;
}

.ai-kb-search-content {
  font-size: 12px;
  color: var(--el-text-color-regular, #606266);
  line-height: 1.5;
  max-height: 100px;
  overflow: hidden;
}

.ai-kb-search-empty {
  font-size: 12px;
  color: var(--el-text-color-placeholder, #a8abb2);
  padding: 20px;
  text-align: center;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
}

/* 设置 */
.ai-kb-settings-form {
  max-width: 500px;
}

.ai-kb-settings-form .el-divider {
  margin: 16px 0 12px;
}

/* 智能体关联 */
.ai-kb-bindings-section {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.ai-kb-bindings-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 13px;
  font-weight: 600;
  color: var(--el-text-color-primary, #303133);
}

.ai-kb-bindings-empty {
  font-size: 12px;
  color: var(--el-text-color-placeholder, #a8abb2);
  padding: 16px;
  text-align: center;
}

.ai-kb-bindings-list {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.ai-kb-binding-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 12px;
  border: 1px solid var(--el-border-color-lighter, #ebeef5);
  border-radius: 8px;
}

.ai-kb-binding-info {
  display: flex;
  align-items: center;
  gap: 8px;
  flex: 1;
  min-width: 0;
}

.ai-kb-binding-name {
  font-size: 13px;
  font-weight: 500;
  color: var(--el-text-color-primary, #303133);
}

.ai-kb-binding-priority {
  font-size: 11px;
  color: var(--el-text-color-secondary, #909399);
}

.ai-kb-doc-tag.is-mode-auto { background: #e8f4fd; color: #409eff; }
.ai-kb-doc-tag.is-mode-always { background: #f0f9eb; color: #67c23a; }
.ai-kb-doc-tag.is-mode-never { background: var(--el-fill-color, #e4e7ed); color: var(--el-text-color-placeholder, #a8abb2); }

/* 文档表格增加分块列 */
.ai-kb-doc-header,
.ai-kb-doc-item {
  grid-template-columns: minmax(120px,1fr) 52px 56px 48px 60px 52px !important;
  min-width: 500px !important;
}

.ai-kb-doc-h-chunks,
.ai-kb-doc-item-chunks {
  text-align: center;
  color: var(--el-text-color-secondary, #909399);
  font-size: 11px;
}

.ai-form-tip {
  font-size: 11px;
  color: var(--el-text-color-placeholder, #a8abb2);
  line-height: 1.5;
  margin-top: 4px;
}

.ai-form-option-tip {
  font-size: 12px;
  color: var(--el-text-color-placeholder, #a8abb2);
}
</style>
