<template>
  <div class="app-container">
    <div class="knowledge-layout">
      <!-- 左侧：知识库列表 -->
      <div class="knowledge-sidebar">
        <div class="sidebar-header">
          <span>知识库</span>
          <el-button type="primary" size="small" @click="handleCreate">
            <el-icon><Plus /></el-icon>
          </el-button>
        </div>
        <div class="sidebar-list">
          <div
            v-for="kb in knowledgeBases"
            :key="kb.id"
            class="kb-card"
            :class="{ active: currentKb?.id === kb.id }"
            @click="selectKb(kb)"
          >
            <div class="kb-card-title">{{ kb.name }}</div>
            <div class="kb-card-info">
              <span>{{ kb.doc_count }} 文档</span>
              <span>{{ kb.vector_count }} 向量</span>
            </div>
          </div>
          <el-empty v-if="!knowledgeBases.length" description="暂无知识库" />
        </div>
      </div>

      <!-- 右侧：知识库详情 -->
      <div class="knowledge-main" v-if="currentKb">
        <el-tabs v-model="activeTab">
          <!-- 文档管理 -->
          <el-tab-pane label="文档管理" name="documents">
            <div class="tab-header">
              <el-button type="primary" @click="showAddDocDialog = true">
                <el-icon><Plus /></el-icon> 添加文档
              </el-button>
              <el-button @click="loadDocuments">刷新</el-button>
            </div>
            <el-table :data="documents" v-loading="docLoading" stripe>
              <el-table-column prop="title" label="标题" min-width="200" show-overflow-tooltip />
              <el-table-column prop="source_type" label="来源" width="100">
                <template #default="{ row }">
                  <el-tag size="small">{{ sourceTypeMap[row.source_type] || row.source_type }}</el-tag>
                </template>
              </el-table-column>
              <el-table-column prop="status" label="状态" width="100">
                <template #default="{ row }">
                  <el-tag :type="statusTypeMap[row.status]" size="small">
                    {{ statusMap[row.status] || row.status }}
                  </el-tag>
                </template>
              </el-table-column>
              <el-table-column prop="word_count" label="字数" width="100" />
              <el-table-column prop="chunk_count" label="分块" width="80" />
              <el-table-column prop="create_time" label="创建时间" width="170" />
              <el-table-column label="操作" width="160" fixed="right">
                <template #default="{ row }">
                  <el-button size="small" @click="handleReprocess(row)">重新处理</el-button>
                  <el-button size="small" type="danger" @click="handleDeleteDoc(row)">删除</el-button>
                </template>
              </el-table-column>
            </el-table>
          </el-tab-pane>

          <!-- 搜索测试 -->
          <el-tab-pane label="搜索测试" name="search">
            <div class="search-panel">
              <el-input
                v-model="searchQuery"
                placeholder="输入查询内容测试检索效果"
                @keyup.enter="handleSearch"
              >
                <template #append>
                  <el-button @click="handleSearch" :loading="searchLoading">搜索</el-button>
                </template>
              </el-input>
              <div class="search-results" v-if="searchResults.length">
                <div v-for="(result, idx) in searchResults" :key="idx" class="search-result-item">
                  <div class="result-header">
                    <span class="result-title">{{ result.metadata?.title || '未知来源' }}</span>
                    <el-tag size="small" type="success">相关度: {{ (result.score * 100).toFixed(1) }}%</el-tag>
                  </div>
                  <div class="result-content">{{ result.content }}</div>
                </div>
              </div>
              <el-empty v-else-if="searchSearched" description="未找到相关内容" />
            </div>
          </el-tab-pane>

          <!-- 设置 -->
          <el-tab-pane label="设置" name="settings">
            <el-form :model="currentKb" label-width="120px" style="max-width: 600px">
              <el-divider content-position="left">嵌入配置</el-divider>
              <el-form-item label="嵌入引擎">
                <el-select v-model="currentKb.embedding_engine">
                  <el-option label="OpenAI" value="openai" />
                  <el-option label="Ollama" value="ollama" />
                </el-select>
              </el-form-item>
              <el-form-item label="嵌入模型">
                <el-input v-model="currentKb.embedding_model" />
              </el-form-item>
              <el-form-item label="API 地址">
                <el-input v-model="currentKb.embedding_api_url" placeholder="留空则使用 AI 助手的 API 地址" />
              </el-form-item>
              <el-form-item label="API 密钥">
                <el-input v-model="currentKb.embedding_api_key" type="password" show-password placeholder="留空则使用 AI 助手的 API Key" />
              </el-form-item>
              <el-form-item label="嵌入维度">
                <el-input-number v-model="currentKb.embedding_dimensions" :min="0" :max="4096" placeholder="留空自动" />
              </el-form-item>

              <el-divider content-position="left">分块配置</el-divider>
              <el-form-item label="分块大小">
                <el-input-number v-model="currentKb.chunk_size" :min="100" :max="8000" :step="100" />
              </el-form-item>
              <el-form-item label="分块重叠">
                <el-input-number v-model="currentKb.chunk_overlap" :min="0" :max="500" />
              </el-form-item>

              <el-divider content-position="left">检索配置</el-divider>
              <el-form-item label="相似性阈值">
                <el-slider v-model="currentKb.similarity_threshold" :min="0" :max="1" :step="0.05" show-input />
              </el-form-item>
              <el-form-item label="返回文档数">
                <el-input-number v-model="currentKb.top_k" :min="1" :max="20" />
              </el-form-item>

              <el-form-item>
                <el-button type="primary" @click="handleSaveSettings">保存设置</el-button>
                <el-button @click="handleTestEmbedding">测试嵌入连接</el-button>
              </el-form-item>
            </el-form>
          </el-tab-pane>

          <!-- 智能体关联 -->
          <el-tab-pane label="智能体关联" name="bindings">
            <div class="tab-header">
              <el-button type="primary" @click="showAddBindingDialog = true">
                <el-icon><Plus /></el-icon> 关联智能体
              </el-button>
            </div>
            <el-table :data="agentBindings" stripe>
              <el-table-column prop="agent_name" label="智能体" />
              <el-table-column prop="search_mode" label="搜索模式" width="120">
                <template #default="{ row }">
                  <el-tag size="small">{{ searchModeMap[row.search_mode] }}</el-tag>
                </template>
              </el-table-column>
              <el-table-column prop="priority" label="优先级" width="100" />
              <el-table-column label="操作" width="100">
                <template #default="{ row }">
                  <el-button size="small" type="danger" @click="handleDeleteBinding(row)">删除</el-button>
                </template>
              </el-table-column>
            </el-table>
          </el-tab-pane>
        </el-tabs>
      </div>

      <!-- 未选中知识库 -->
      <div class="knowledge-empty" v-else>
        <el-empty description="请选择或创建知识库" />
      </div>
    </div>

    <!-- 创建/编辑知识库对话框 -->
    <el-dialog v-model="showKbDialog" :title="kbForm.id ? '编辑知识库' : '创建知识库'" width="500px">
      <el-form :model="kbForm" label-width="100px">
        <el-form-item label="名称" required>
          <el-input v-model="kbForm.name" />
        </el-form-item>
        <el-form-item label="描述">
          <el-input v-model="kbForm.description" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="嵌入引擎">
          <el-select v-model="kbForm.embedding_engine">
            <el-option label="OpenAI" value="openai" />
            <el-option label="Ollama" value="ollama" />
          </el-select>
        </el-form-item>
        <el-form-item label="嵌入模型">
          <el-input v-model="kbForm.embedding_model" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showKbDialog = false">取消</el-button>
        <el-button type="primary" @click="handleSaveKb">确定</el-button>
      </template>
    </el-dialog>

    <!-- 添加文档对话框 -->
    <el-dialog v-model="showAddDocDialog" title="添加文档" width="600px">
      <el-tabs v-model="addDocTab">
        <el-tab-pane label="网页URL" name="url">
          <el-form label-width="80px">
            <el-form-item label="URL">
              <el-input v-model="addDocForm.url" placeholder="https://example.com" />
            </el-form-item>
            <el-form-item>
              <el-button type="primary" @click="handleAddDoc('url')">添加</el-button>
            </el-form-item>
          </el-form>
        </el-tab-pane>
        <el-tab-pane label="纯文本" name="text">
          <el-form label-width="80px">
            <el-form-item label="标题">
              <el-input v-model="addDocForm.title" />
            </el-form-item>
            <el-form-item label="内容">
              <el-input v-model="addDocForm.text" type="textarea" :rows="6" />
            </el-form-item>
            <el-form-item>
              <el-button type="primary" @click="handleAddDoc('text')">添加</el-button>
            </el-form-item>
          </el-form>
        </el-tab-pane>
        <el-tab-pane label="文件上传" name="file">
          <el-form label-width="80px">
            <el-form-item label="文件">
              <el-upload
                ref="fileUploadRef"
                :auto-upload="false"
                :show-file-list="true"
                :limit="1"
                :on-change="handleFileChange"
                :on-exceed="() => { ElMessage.warning('只能上传一个文件') }"
              >
                <el-button type="primary">选择文件</el-button>
                <template #tip>
                  <div style="font-size:12px;color:var(--el-text-color-secondary);margin-top:4px">
                    支持 txt、md、pdf、docx 等常见格式
                  </div>
                </template>
              </el-upload>
            </el-form-item>
            <el-form-item>
              <el-button type="primary" @click="handleAddDoc('file')" :loading="fileUploading">上传并添加</el-button>
            </el-form-item>
          </el-form>
        </el-tab-pane>
      </el-tabs>
    </el-dialog>

    <!-- 添加智能体关联对话框 -->
    <el-dialog v-model="showAddBindingDialog" title="关联智能体" width="500px">
      <el-form :model="bindingForm" label-width="100px">
        <el-form-item label="智能体">
          <el-select v-model="bindingForm.agent_config" placeholder="选择智能体">
            <el-option
              v-for="agent in availableAgents"
              :key="agent.id"
              :label="agent.name"
              :value="agent.id"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="搜索模式">
          <el-select v-model="bindingForm.search_mode">
            <el-option label="自动" value="auto" />
            <el-option label="始终搜索" value="always" />
            <el-option label="不搜索" value="never" />
          </el-select>
        </el-form-item>
        <el-form-item label="优先级">
          <el-input-number v-model="bindingForm.priority" :min="0" :max="100" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleSaveBinding">确定</el-button>
        </el-form-item>
      </el-form>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import {
  listKnowledgeBases, addKnowledgeBase, updateKnowledgeBase, deleteKnowledgeBase,
  listKnowledgeDocuments, deleteKnowledgeDocument, reprocessDocument,
  addFromUrl, addFromText, addFromFile,
  searchKnowledge, testEmbedding,
  listAgentBindings, addAgentBinding, deleteAgentBinding,
} from '@/api/tools/knowledge'
import { listAgentConfigs } from '@/api/tools/ai'

// 状态映射
const sourceTypeMap = { url: '网页URL', text: '纯文本', file: '文件上传' }
const statusMap = { pending: '待处理', processing: '向量化中', completed: '已完成', failed: '处理失败' }
const statusTypeMap = { pending: 'info', processing: 'warning', completed: 'success', failed: 'danger' }
const searchModeMap = { auto: '自动', always: '始终搜索', never: '不搜索' }

// 知识库列表
const knowledgeBases = ref([])
const currentKb = ref(null)
const activeTab = ref('documents')

// 文档列表
const documents = ref([])
const docLoading = ref(false)

// 搜索
const searchQuery = ref('')
const searchResults = ref([])
const searchLoading = ref(false)
const searchSearched = ref(false)

// 对话框
const showKbDialog = ref(false)
const kbForm = ref({})
const showAddDocDialog = ref(false)
const addDocTab = ref('url')
const addDocForm = ref({ url: '', title: '', text: '' })
const fileUploadRef = ref(null)
const fileUploading = ref(false)
const showAddBindingDialog = ref(false)
const bindingForm = ref({ agent_config: '', search_mode: 'auto', priority: 0 })
const availableAgents = ref([])
const agentBindings = ref([])

// 加载知识库列表
async function loadKnowledgeBases() {
  const res = await listKnowledgeBases()
  knowledgeBases.value = res.data || []
}

// 选择知识库
function selectKb(kb) {
  currentKb.value = kb
  activeTab.value = 'documents'
  loadDocuments()
  loadBindings()
}

// 加载文档列表
async function loadDocuments() {
  if (!currentKb.value) return
  docLoading.value = true
  try {
    const res = await listKnowledgeDocuments({ knowledge_base: currentKb.value.id })
    documents.value = res.data || []
  } finally {
    docLoading.value = false
  }
}

// 加载智能体关联
async function loadBindings() {
  if (!currentKb.value) return
  const res = await listAgentBindings({ knowledge_base: currentKb.value.id })
  agentBindings.value = res.data || []
}

// 创建知识库
function handleCreate() {
  kbForm.value = {
    name: '', description: '',
    embedding_engine: 'openai', embedding_model: 'text-embedding-3-small',
  }
  showKbDialog.value = true
}

// 保存知识库
async function handleSaveKb() {
  if (kbForm.value.id) {
    await updateKnowledgeBase(kbForm.value.id, kbForm.value)
  } else {
    await addKnowledgeBase(kbForm.value)
  }
  ElMessage.success('保存成功')
  showKbDialog.value = false
  loadKnowledgeBases()
}

// 保存设置
async function handleSaveSettings() {
  await updateKnowledgeBase(currentKb.value.id, currentKb.value)
  ElMessage.success('设置已保存')
}

// 测试嵌入连接
async function handleTestEmbedding() {
  try {
    const res = await testEmbedding({
      api_url: currentKb.value.embedding_api_url,
      api_key: currentKb.value.embedding_api_key,
      embedding_model: currentKb.value.embedding_model,
      embedding_dimensions: currentKb.value.embedding_dimensions,
    })
    if (res.code === 2000) {
      ElMessage.success(`连接成功，维度: ${res.data.dimensions}`)
    } else {
      ElMessage.error(res.msg || '连接失败')
    }
  } catch (e) {
    ElMessage.error('连接失败')
  }
}

// 添加文档
async function handleAddDoc(type) {
  const kbId = currentKb.value.id
  try {
    if (type === 'url') {
      await addFromUrl({ knowledge_base_id: kbId, url: addDocForm.value.url })
    } else if (type === 'text') {
      await addFromText({ knowledge_base_id: kbId, title: addDocForm.value.title, text: addDocForm.value.text })
    } else if (type === 'file') {
      if (!addDocForm.value.file) {
        ElMessage.warning('请先选择文件')
        return
      }
      fileUploading.value = true
      const formData = new FormData()
      formData.append('knowledge_base_id', kbId)
      formData.append('file', addDocForm.value.file)
      await addFromFile(formData)
      addDocForm.value.file = null
      fileUploadRef.value?.clearFiles()
    }
    ElMessage.success('文档添加成功')
    showAddDocDialog.value = false
  } catch (e) {
    ElMessage.error('添加失败')
    return
  } finally {
    fileUploading.value = false
  }
  // 添加成功后刷新列表（与添加操作分离，避免错误被误吞）
  await loadKnowledgeBases()
  await loadDocuments()
}

function handleFileChange(uploadFile) {
  addDocForm.value.file = uploadFile.raw
}

// 重新处理文档
async function handleReprocess(row) {
  await reprocessDocument(row.id)
  ElMessage.success('已提交重新处理')
  loadDocuments()
}

// 删除文档
async function handleDeleteDoc(row) {
  await ElMessageBox.confirm('确定删除该文档？', '提示')
  await deleteKnowledgeDocument(row.id)
  ElMessage.success('删除成功')
  loadDocuments()
}

// 搜索测试
async function handleSearch() {
  if (!searchQuery.value) return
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

// 保存智能体关联
async function handleSaveBinding() {
  await addAgentBinding({
    knowledge_base: currentKb.value.id,
    ...bindingForm.value,
  })
  ElMessage.success('关联成功')
  showAddBindingDialog.value = false
  loadBindings()
}

// 删除智能体关联
async function handleDeleteBinding(row) {
  await deleteAgentBinding(row.id)
  ElMessage.success('删除成功')
  loadBindings()
}

// 加载可用智能体
async function loadAgents() {
  const res = await listAgentConfigs()
  availableAgents.value = res.data || []
}

onMounted(() => {
  loadKnowledgeBases()
  loadAgents()
})
</script>

<style scoped>
.knowledge-layout {
  display: flex;
  height: calc(100vh - 120px);
  gap: 16px;
}

.knowledge-sidebar {
  width: 280px;
  border-right: 1px solid var(--el-border-color-light);
  display: flex;
  flex-direction: column;
}

.sidebar-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 16px;
  font-weight: 600;
  font-size: 16px;
  border-bottom: 1px solid var(--el-border-color-light);
}

.sidebar-list {
  flex: 1;
  overflow-y: auto;
  padding: 8px;
}

.kb-card {
  padding: 12px;
  border-radius: 8px;
  cursor: pointer;
  margin-bottom: 4px;
  transition: background 0.2s;
}

.kb-card:hover {
  background: var(--el-fill-color-light);
}

.kb-card.active {
  background: var(--el-color-primary-light-9);
  border: 1px solid var(--el-color-primary-light-7);
}

.kb-card-title {
  font-weight: 500;
  margin-bottom: 4px;
}

.kb-card-info {
  font-size: 12px;
  color: var(--el-text-color-secondary);
  display: flex;
  gap: 12px;
}

.knowledge-main {
  flex: 1;
  padding: 16px;
  overflow-y: auto;
}

.knowledge-empty {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
}

.tab-header {
  margin-bottom: 16px;
  display: flex;
  gap: 8px;
}

.search-panel {
  max-width: 800px;
}

.search-results {
  margin-top: 16px;
}

.search-result-item {
  padding: 12px;
  border: 1px solid var(--el-border-color-lighter);
  border-radius: 8px;
  margin-bottom: 8px;
}

.result-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.result-title {
  font-weight: 500;
}

.result-content {
  font-size: 13px;
  color: var(--el-text-color-regular);
  line-height: 1.6;
  max-height: 120px;
  overflow: hidden;
  text-overflow: ellipsis;
}
</style>
