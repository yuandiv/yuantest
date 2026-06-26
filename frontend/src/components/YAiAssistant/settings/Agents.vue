<template>
  <div class="ai-setting-panel">
    <div class="ai-setting-panel-header">
      <h3>智能体配置</h3>
    </div>
    <div class="ai-agent-split">
      <!-- 左侧：智能体列表 -->
      <div class="ai-agent-list-panel">
        <div class="ai-agent-list-title">
          <span>智能体列表</span>
          <el-button size="small" type="primary" link @click="showAddDialog = true">
            <el-icon :size="14"><Plus /></el-icon> 添加
          </el-button>
        </div>
        <div v-if="agentConfigs.length === 0" class="ai-kb-list-empty">暂无智能体配置</div>
        <div v-else class="ai-agent-list-items">
          <div v-for="agent in agentConfigs" :key="agent.id"
            class="ai-agent-list-item"
            :class="{ 'is-active': currentAgent && currentAgent.id === agent.id }"
            @click="selectAgent(agent)">
            <div class="ai-agent-list-item-left">
              <div class="ai-agent-list-item-name">
                <span>{{ agent.name }}</span>
              </div>
            </div>
            <div class="ai-agent-list-item-right">
              <el-tag v-if="agent.is_builtin" size="small" type="info" effect="plain">内置</el-tag>
            </div>
          </div>
        </div>
      </div>

      <!-- 右侧：智能体详情 -->
      <div class="ai-agent-detail-panel">
        <div v-if="!currentAgent" class="ai-agent-detail-empty">
          <el-icon :size="28"><Setting /></el-icon>
          <span>请选择一个智能体查看或编辑配置</span>
        </div>
        <template v-else>
          <div class="ai-agent-detail-header">
            <div class="ai-agent-detail-title">
              <span>{{ currentAgent.name }}</span>
              <el-button v-if="!currentAgent.is_builtin" size="small" type="danger" link @click="handleDelete">
                <el-icon :size="14"><Delete /></el-icon> 删除
              </el-button>
              <el-button size="small" type="primary" link @click="openPromptDialog">
                <el-icon :size="14"><Edit /></el-icon> 编辑提示词
              </el-button>
            </div>
          </div>
          <el-form :model="editForm" label-width="110px" label-position="left" size="small" class="ai-agent-detail-form">
            <el-form-item label="描述">
              <el-input v-model="editForm.description" @input="onFormChange" />
            </el-form-item>
            <el-form-item label="最大对话轮次">
              <el-input-number v-model="editForm.max_rounds" :min="1" :max="100" controls-position="right" style="width: 100%" @change="onFormChange" />
            </el-form-item>
            <el-form-item label="最大迭代次数">
              <el-input-number v-model="editForm.max_iterations" :min="1" :max="50" controls-position="right" style="width: 100%" @change="onFormChange" />
            </el-form-item>
            <el-form-item label="最大 Token">
              <el-input-number v-model="editForm.max_tokens" :min="256" :max="32768" :step="256" controls-position="right" style="width: 100%" @change="onFormChange" />
            </el-form-item>
            <el-form-item label="温度">
              <div class="ai-slider-row">
                <span class="ai-slider-label">精确</span>
                <el-slider v-model="editForm.temperature" :min="0" :max="2" :step="0.1" style="flex: 1" @change="onFormChange" />
                <span class="ai-slider-label">创意</span>
                <span class="ai-slider-value">{{ editForm.temperature }}</span>
              </div>
            </el-form-item>
          </el-form>

          <!-- 关联知识库 -->
          <div v-if="knowledgeBases.length > 0" class="ai-agent-kb-section">
            <div class="ai-agent-kb-title">关联知识库</div>
            <div class="ai-agent-kb-hint">选择此智能体可检索哪些知识库</div>
            <y-select
              v-model="selectedKbIds"
              multiple
              placeholder="请选择关联的知识库"
              :options="knowledgeBases"
              @change="onKbSelectionChange"
            />
          </div>

          <div v-if="dirty" class="ai-agent-detail-footer">
            <el-button size="small" @click="cancelEdit">取消</el-button>
            <el-button size="small" type="primary" @click="handleSave">保存</el-button>
          </div>
        </template>
      </div>
    </div>

    <!-- 编辑提示词对话框 -->
    <el-dialog v-model="showPromptDialog" title="编辑智能体提示词" width="640px" append-to-body @close="cancelPromptEdit">
      <div class="ai-prompt-edit-hint">此提示词将在每次对话时作为系统指令发送给 AI，用于定义智能体的角色和行为。</div>
      <el-input v-model="promptEditText" type="textarea" :rows="16" placeholder="输入系统提示词..." :disabled="currentAgent?.is_builtin" />
      <template #footer>
        <el-button @click="showPromptDialog = false">取消</el-button>
        <el-button v-if="!currentAgent?.is_builtin" type="primary" @click="handleSavePrompt">保存</el-button>
      </template>
    </el-dialog>

    <!-- 添加智能体对话框 -->
    <el-dialog v-model="showAddDialog" title="添加智能体" width="520px" append-to-body>
      <el-form :model="addForm" label-width="100px" label-position="left">
        <el-form-item label="名称"><el-input v-model="addForm.name" placeholder="智能体名称" /></el-form-item>
        <el-form-item label="描述"><el-input v-model="addForm.description" type="textarea" :rows="2" placeholder="简短描述此智能体的用途" /></el-form-item>
        <el-form-item label="提示词"><el-input v-model="addForm.system_prompt" type="textarea" :rows="8" placeholder="输入系统提示词，定义智能体的角色和行为..." /></el-form-item>
        <el-form-item label="最大对话轮次"><el-input-number v-model="addForm.max_rounds" :min="1" :max="100" controls-position="right" style="width: 100%" /></el-form-item>
        <el-form-item label="最大迭代次数"><el-input-number v-model="addForm.max_iterations" :min="1" :max="50" controls-position="right" style="width: 100%" /></el-form-item>
        <el-form-item label="温度">
          <div class="ai-slider-row">
            <span class="ai-slider-label">精确</span>
            <el-slider v-model="addForm.temperature" :min="0" :max="2" :step="0.1" style="flex: 1" />
            <span class="ai-slider-label">创意</span>
            <span class="ai-slider-value">{{ addForm.temperature }}</span>
          </div>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showAddDialog = false">取消</el-button>
        <el-button type="primary" @click="handleAddAgent">创建</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { Setting, Edit, Plus, Delete } from '@element-plus/icons-vue'
import { ElMessage, ElMessageBox } from 'element-plus'

const props = defineProps({
  agentConfigs: { type: Array, default: () => [] },
  knowledgeBases: { type: Array, default: () => [] },
  agentBindings: { type: Array, default: () => [] },
})
const emit = defineEmits(['update-agent', 'toggle-kb-agent', 'add-agent', 'delete-agent'])

const currentAgent = ref(null)
const dirty = ref(false)
const selectedKbIds = ref([])
const showPromptDialog = ref(false)
const promptEditText = ref('')
const showAddDialog = ref(false)
const addForm = reactive({
  name: '', description: '', system_prompt: '',
  max_rounds: 20, max_iterations: 10, max_tokens: 4096, temperature: 0.7,
})
const editForm = reactive({
  id: null, name: '', description: '',
  max_rounds: 20, max_iterations: 10, max_tokens: 4096, temperature: 0.7, enabled: true,
  system_prompt: '',
})
let savedSnapshot = null

function selectAgent(agent) {
  if (dirty.value) {
    ElMessage.warning('请先保存或取消当前修改')
    return
  }
  currentAgent.value = agent
  Object.assign(editForm, {
    id: agent.id, name: agent.name, description: agent.description || '',
    max_rounds: agent.max_rounds ?? 20,
    max_iterations: agent.max_iterations ?? 10,
    max_tokens: agent.max_tokens ?? 4096,
    temperature: agent.temperature ?? 0.7,
    enabled: agent.enabled,
    system_prompt: agent.system_prompt || '',
  })
  savedSnapshot = JSON.stringify(editForm)
  dirty.value = false
  // 同步当前智能体关联的知识库
  selectedKbIds.value = props.agentBindings
    .filter(b => String(b.agent_config) === String(agent.id))
    .map(b => String(b.knowledge_base))
}

function onFormChange() {
  dirty.value = savedSnapshot !== null && JSON.stringify(editForm) !== savedSnapshot
}

function cancelEdit() {
  if (currentAgent.value) {
    selectAgent(currentAgent.value)
  }
}

function handleSave() {
  emit('update-agent', { ...editForm })
  savedSnapshot = JSON.stringify(editForm)
  dirty.value = false
}

function handleSavePrompt() {
  editForm.system_prompt = promptEditText.value
  emit('update-agent', { ...editForm })
  savedSnapshot = JSON.stringify(editForm)
  showPromptDialog.value = false
  ElMessage.success('提示词已保存')
}

async function handleDelete() {
  if (!currentAgent.value || currentAgent.value.is_builtin) return
  try {
    await ElMessageBox.confirm(`确认删除智能体"${currentAgent.value.name}"？此操作不可恢复。`, '确认删除', {
      confirmButtonText: '删除',
      cancelButtonText: '取消',
      type: 'warning',
    })
    emit('delete-agent', currentAgent.value.id)
    currentAgent.value = null
  } catch (e) {
    // 用户取消
  }
}

function handleAddAgent() {
  if (!addForm.name.trim()) {
    ElMessage.warning('请输入智能体名称')
    return
  }
  emit('add-agent', { ...addForm })
  showAddDialog.value = false
  addForm.name = ''
  addForm.description = ''
  addForm.system_prompt = ''
  addForm.max_rounds = 20
  addForm.max_iterations = 10
  addForm.max_tokens = 4096
  addForm.temperature = 0.7
  ElMessage.success('智能体创建成功')
}

function cancelPromptEdit() {
  // 关闭对话框时将内容还原
  if (currentAgent.value) {
    promptEditText.value = currentAgent.value.system_prompt || ''
  }
}

function openPromptDialog() {
  promptEditText.value = editForm.system_prompt || ''
  showPromptDialog.value = true
}

function toggleEnabled(agent) {
  emit('update-agent', { ...agent, enabled: !agent.enabled })
}

// 默认选中第一个智能体
watch(() => props.agentConfigs, (list) => {
  if (list.length > 0 && !currentAgent.value) {
    selectAgent(list[0])
  }
}, { immediate: true })

// 外部 agentBindings 更新时，同步 selectedKbIds
watch(() => props.agentBindings, () => {
  if (currentAgent.value) {
    selectedKbIds.value = props.agentBindings
      .filter(b => String(b.agent_config) === String(currentAgent.value.id))
      .map(b => String(b.knowledge_base))
  }
})

function onKbSelectionChange(newIds) {
  const agentId = currentAgent.value?.id
  if (!agentId) return
  const oldIds = [...newIds] // 先备份
  // diff：找出新增和移除的 KB
  const currentIds = props.agentBindings
    .filter(b => String(b.agent_config) === String(agentId))
    .map(b => String(b.knowledge_base))
  const added = newIds.filter(id => !currentIds.includes(id))
  const removed = currentIds.filter(id => !newIds.includes(id))
  added.forEach(id => emit('toggle-kb-agent', id, agentId))
  removed.forEach(id => emit('toggle-kb-agent', id, agentId))
}
</script>

<style scoped>
.ai-agent-split { display: flex; gap: 12px; padding: 0 20px 16px; min-height: 260px; }

/* 左侧面板 */
.ai-agent-list-panel { width: 150px; flex-shrink: 0; border: 1px solid var(--el-border-color-lighter, #ebeef5); border-radius: 8px; display: flex; flex-direction: column; overflow: hidden; }
.ai-agent-list-title { font-size: 12px; font-weight: 600; color: var(--el-text-color-placeholder, #a8abb2); padding: 10px 12px; border-bottom: 1px solid var(--el-border-color-lighter, #ebeef5); }
.ai-agent-list-items { flex: 1; overflow-y: auto; display: flex; flex-direction: column; gap: 2px; padding: 4px; }
.ai-agent-list-item { display: flex; align-items: center; gap: 6px; padding: 8px 10px; border-radius: 6px; cursor: pointer; transition: all 0.2s;
  &:hover { background: var(--el-fill-color-light, #f5f7fa); }
  &.is-active { background: var(--el-color-primary-light-9, #ecf5ff); }
}
.ai-agent-list-item-left { flex: 1; min-width: 0; }
.ai-agent-list-item-name { display: flex; align-items: center; gap: 6px; font-size: 13px; font-weight: 500; color: var(--el-text-color-primary, #303133); }
.ai-agent-list-item-type { font-size: 11px; color: var(--el-text-color-placeholder, #a8abb2); }
.ai-agent-list-item-right { flex-shrink: 0; }

/* 右侧面板 */
.ai-agent-detail-panel { flex: 1; min-width: 0; }
.ai-agent-detail-empty { display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 60px 20px; color: var(--el-text-color-placeholder, #a8abb2); gap: 8px; font-size: 13px; }
.ai-agent-detail-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 12px; }
.ai-agent-detail-title { display: flex; align-items: center; gap: 8px; font-size: 15px; font-weight: 600; color: var(--el-text-color-primary, #303133); }
.ai-agent-detail-type { font-size: 11px; color: var(--el-text-color-placeholder, #a8abb2); font-weight: 400; }
.ai-agent-detail-form { padding-top: 4px; }

.ai-agent-kb-section { margin-top: 16px; padding-top: 12px; border-top: 1px solid var(--el-border-color-lighter, #ebeef5); }
.ai-agent-kb-title { font-size: 13px; font-weight: 600; color: var(--el-text-color-primary, #303133); margin-bottom: 2px; }
.ai-agent-kb-hint { font-size: 11px; color: var(--el-text-color-placeholder, #a8abb2); margin-bottom: 8px; }

.ai-agent-detail-footer { display: flex; justify-content: flex-end; gap: 8px; padding: 12px 0 0; border-top: 1px solid var(--el-border-color-lighter, #ebeef5); margin-top: 12px; }

.ai-prompt-edit-hint { font-size: 12px; color: var(--el-text-color-secondary, #909399); margin-bottom: 12px; line-height: 1.6; }
</style>
