<template>
  <div class="ai-setting-panel">
    <div class="ai-setting-panel-header">
      <h3>模型配置</h3>
    </div>

    <div class="ai-model-split">
      <!-- 左侧：模型列表 -->
      <div class="ai-model-list-panel">
        <div class="ai-model-list-title">
          <span>模型列表</span>
          <span class="ai-model-list-add-btn" @click="openAddDialog">
            <el-icon :size="16"><Plus /></el-icon>
          </span>
        </div>
        <div v-if="loading" class="ai-kb-list-empty">加载中...</div>
        <div v-else-if="models.length === 0" class="ai-kb-list-empty">暂无模型配置</div>
        <div v-else class="ai-model-list-items">
          <div v-for="m in models" :key="m.id"
            class="ai-model-list-item"
            :class="{ 'is-active': currentModel && currentModel.id === m.id }"
            @click="selectModel(m)">
            <div class="ai-model-list-item-content">
              <div class="ai-model-list-item-name">{{ m.name }}</div>
              <div class="ai-model-list-item-meta">{{ m.model_name }}</div>
            </div>
            <span class="ai-model-list-item-del" @click.stop="deleteModel(m)"><el-icon :size="12"><Delete /></el-icon></span>
          </div>
        </div>
      </div>

      <!-- 右侧：模型详细配置 -->
      <div class="ai-model-detail-panel">
        <div v-if="!currentModel" class="ai-model-detail-empty">
          <el-icon :size="28"><Monitor /></el-icon>
          <span>请选择一个模型查看或编辑配置</span>
        </div>
        <template v-else>
          <div class="ai-model-detail-header">
            <div class="ai-model-detail-title">{{ currentModel.name }}</div>
            <div class="ai-model-detail-actions"></div>
          </div>
          <el-form :model="editForm" label-width="100px" label-position="left" class="ai-model-detail-form">
            <el-form-item label="显示名称">
              <el-input v-model="editForm.name" @input="onFormChange" placeholder="例如：DeepSeek-v4-flash、BGE-M3" />
            </el-form-item>
            <el-form-item label="模型名称">
              <el-input v-model="editForm.model_name" @input="onFormChange" placeholder="例如：deepseek-v4-flash、bge-m3" />
            </el-form-item>
            <el-form-item label="API 地址">
              <el-input v-model="editForm.api_url" @input="onFormChange" placeholder="https://api.openai.com/v1" />
            </el-form-item>
            <el-form-item label="API Key">
              <div class="ai-model-apikey-wrapper">
                <el-input v-model="editForm.api_key" type="password" show-password @input="onFormChange" placeholder="已设置密钥，留空则不修改" />
                <span v-if="currentModel && !editForm.api_key" class="ai-model-apikey-badge">已配置</span>
              </div>
            </el-form-item>
            <el-form-item label="类型">
              <el-checkbox-group v-model="editForm.model_type" @change="onFormChange">
                <el-checkbox value="vision">视觉</el-checkbox>
                <el-checkbox value="embedding">嵌入</el-checkbox>
                <el-checkbox value="reasoning">推理</el-checkbox>
                <el-checkbox value="tool">工具</el-checkbox>
              </el-checkbox-group>
            </el-form-item>
          </el-form>
          <div class="ai-model-detail-footer">
            <div class="ai-model-detail-footer-left">
              <el-button size="small" :loading="testingModel" :disabled="!editForm.api_url" @click="testModelConnection">
                <el-icon v-if="!testingModel" :size="14" style="margin-right: 4px"><Connection /></el-icon>
                {{ testingModel ? "测试中..." : "测试连接" }}
              </el-button>
              <span v-if="testModelResult" class="ai-model-test-result" :class="testModelResult.success ? 'is-success' : 'is-error'">
                <el-icon :size="14">{{ testModelResult.success ? '✓' : '✗' }}</el-icon>
                {{ testModelResult.success ? '连接成功' : testModelResult.error }}
              </span>
            </div>
            <div v-if="dirty" class="ai-model-detail-footer-right">
              <el-button @click="cancelEdit">取消</el-button>
              <el-button type="primary" @click="handleSaveDetail">保存</el-button>
            </div>
          </div>
        </template>
      </div>
    </div>

    <!-- 添加模型对话框（新建时使用） -->
    <el-dialog v-model="addDialogVisible" title="添加模型" width="520px" append-to-body>
      <el-form :model="addForm" label-width="100px" label-position="left">
        <el-form-item label="显示名称">
          <el-input v-model="addForm.name" placeholder="例如：DeepSeek-v4-flash、BGE-M3" />
        </el-form-item>
        <el-form-item label="模型名称">
          <el-input v-model="addForm.model_name" placeholder="例如：deepseek-v4-flash、bge-m3" />
        </el-form-item>
        <el-form-item label="API 地址">
          <el-input v-model="addForm.api_url" placeholder="https://api.openai.com/v1" />
        </el-form-item>
        <el-form-item label="API Key">
          <el-input v-model="addForm.api_key" type="password" show-password placeholder="sk-..." />
        </el-form-item>
        <el-form-item label="类型">
          <el-checkbox-group v-model="addForm.model_type">
            <el-checkbox value="vision">视觉</el-checkbox>
            <el-checkbox value="embedding">嵌入</el-checkbox>
            <el-checkbox value="reasoning">推理</el-checkbox>
            <el-checkbox value="tool">工具</el-checkbox>
          </el-checkbox-group>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="addDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleAdd">创建</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, watch, onMounted } from 'vue'
import { Plus, Delete, Connection } from '@element-plus/icons-vue'
import { ElMessageBox, ElMessage } from 'element-plus'
import request from '@/utils/request'

const props = defineProps({
  settings: { type: Object, required: true },
})

const loading = ref(false)
const models = ref([])
const currentModel = ref(null)
const dirty = ref(false)

// 测试连接
const testingModel = ref(false)
const testModelResult = ref(null)

// 新建对话框
const addDialogVisible = ref(false)
const addForm = reactive({
  name: '', model_type: ['embedding'], model_name: '', api_url: '', api_key: '',
  is_active: true,
})

// 右侧编辑表单
const editForm = reactive({
  id: null, name: '', model_type: ['embedding'], model_name: '', api_url: '', api_key: '',
  is_active: true,
})

let savedSnapshot = null

async function loadModels() {
  loading.value = true
  try {
    const res = await request({ url: '/tools/ai/model_configs/', method: 'get' })
    models.value = res.data || []
    // 默认选中第一个
    if (models.value.length > 0 && !currentModel.value) {
      selectModel(models.value[0])
    }
  } catch (e) { /* ignore */ }
  finally { loading.value = false }
}

function selectModel(m) {
  if (dirty.value) {
    ElMessage.warning('请先保存或取消当前修改')
    return
  }
  currentModel.value = m
  Object.assign(editForm, {
    id: m.id, name: m.name, model_type: m.model_type || ['embedding'], model_name: m.model_name,
    api_url: m.api_url, api_key: '', is_active: m.is_active,
  })
  savedSnapshot = JSON.stringify(editForm)
  dirty.value = false
  testModelResult.value = null
}

function onFormChange() {
  dirty.value = savedSnapshot !== null && JSON.stringify(editForm) !== savedSnapshot
}

function cancelEdit() {
  if (currentModel.value) {
    selectModel(currentModel.value)
  }
}

function openAddDialog() {
  addForm.name = ''; addForm.model_type = ['embedding']; addForm.model_name = ''
  addForm.api_url = ''; addForm.api_key = ''; addForm.is_active = true
  addDialogVisible.value = true
}

async function handleAdd() {
  if (!addForm.name || !addForm.model_name || !addForm.api_url) {
    ElMessage.warning('请填写必填项')
    return
  }
  try {
    await request({ url: '/tools/ai/model_configs/', method: 'post', data: { ...addForm } })
    addDialogVisible.value = false
    ElMessage.success('模型已添加')
    await loadModels()
  } catch (e) { /* ignore */ }
}

async function handleSaveDetail() {
  if (!editForm.name || !editForm.model_name || !editForm.api_url) {
    ElMessage.warning('请填写必填项')
    return
  }
  try {
    const data = { ...editForm }
    if (!data.api_key) delete data.api_key
    await request({ url: `/tools/ai/model_configs/${editForm.id}/`, method: 'put', data })
    ElMessage.success('模型已更新')
    savedSnapshot = JSON.stringify(editForm)
    dirty.value = false
    await loadModels()
    // 保持选中状态
    currentModel.value = models.value.find(m => m.id === editForm.id) || currentModel.value
  } catch (e) { /* ignore */ }
}

async function deleteModel(m) {
  try {
    await ElMessageBox.confirm(`确认删除模型"${m.name}"？`, '确认', { type: 'warning' })
    await request({ url: `/tools/ai/model_configs/${m.id}/`, method: 'delete' })
    ElMessage.success('模型已删除')
    if (currentModel.value && currentModel.value.id === m.id) {
      currentModel.value = null
      dirty.value = false
      testModelResult.value = null
    }
    await loadModels()
  } catch (e) { /* user cancel */ }
}

async function testModelConnection() {
  if (!editForm.api_url) return
  testingModel.value = true
  testModelResult.value = null
  try {
    const payload = {
      api_url: editForm.api_url,
    }
    // 优先用编辑框中的 api_key（用户刚输入），否则传 model_config_id 让后端查库
    if (editForm.api_key) {
      payload.api_key = editForm.api_key
    } else if (editForm.id) {
      payload.model_config_id = editForm.id
    }
    const res = await request({
      url: '/tools/ai/test_connection/',
      method: 'post',
      data: payload,
    })
    const resData = res.data || res
    if (resData.success) {
      testModelResult.value = { success: true }
    } else {
      testModelResult.value = { success: false, error: resData.error || '连接失败' }
    }
  } catch (e) {
    testModelResult.value = { success: false, error: e.message || '请求失败' }
  } finally {
    testingModel.value = false
  }
}

onMounted(loadModels)
</script>

<style scoped>
.ai-model-split { display: flex; gap: 12px; padding: 0 20px 16px; min-height: 260px; }

/* 左侧面板 */
.ai-model-list-panel { width: 200px; flex-shrink: 0; border: 1px solid var(--el-border-color-lighter, #ebeef5); border-radius: 8px; display: flex; flex-direction: column; overflow: hidden; }
.ai-model-list-title { font-size: 12px; font-weight: 600; color: var(--el-text-color-placeholder, #a8abb2); padding: 10px 12px; border-bottom: 1px solid var(--el-border-color-lighter, #ebeef5); display: flex; align-items: center; justify-content: space-between; gap: 8px; }
.ai-model-list-add-btn { display: flex; align-items: center; justify-content: center; width: 22px; height: 22px; border-radius: 4px; cursor: pointer; color: var(--el-text-color-placeholder, #a8abb2); transition: all 0.2s;
  &:hover { color: var(--el-color-primary, #409eff); background: var(--el-color-primary-light-9, #ecf5ff); }
}
.ai-model-list-items { flex: 1; overflow-y: auto; display: flex; flex-direction: column; gap: 2px; padding: 4px; }
.ai-model-list-item { display: flex; align-items: center; gap: 6px; padding: 8px 10px; border-radius: 6px; cursor: pointer; transition: all 0.2s;
  &:hover { background: var(--el-fill-color-light, #f5f7fa); }
  &.is-active { background: var(--el-color-primary-light-9, #ecf5ff); }
}
.ai-model-list-item-content { flex: 1; min-width: 0; }
.ai-model-list-item-name { display: flex; align-items: center; font-size: 13px; font-weight: 500; color: var(--el-text-color-primary, #303133); }
.ai-model-list-item-meta { font-size: 11px; color: var(--el-text-color-placeholder, #a8abb2); margin-top: 2px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.ai-model-list-item-del { flex-shrink: 0; color: var(--el-text-color-placeholder, #a8abb2); padding: 2px; border-radius: 4px; display: flex; opacity: 0; transition: all 0.2s;
  .ai-model-list-item:hover & { opacity: 1; }
  &:hover { color: var(--el-color-danger, #f56c6c); background: var(--el-color-danger-light-9, #fef0f0); }
}

/* 右侧面板 — 支持水平滚动 */
.ai-model-detail-panel { flex: 1; min-width: 0; overflow-x: auto; }
.ai-model-detail-empty { display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 60px 20px; color: var(--el-text-color-placeholder, #a8abb2); gap: 8px; font-size: 13px; }
.ai-model-detail-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 12px; min-width: 480px; }
.ai-model-detail-title { font-size: 15px; font-weight: 600; color: var(--el-text-color-primary, #303133); white-space: nowrap; }
.ai-model-detail-actions { display: flex; align-items: center; gap: 8px; flex-shrink: 0; }
.ai-model-detail-form { padding-top: 4px; min-width: 480px; }
.ai-model-apikey-wrapper { display: flex; align-items: center; gap: 8px; width: 100%; }
.ai-model-apikey-badge { flex-shrink: 0; font-size: 11px; color: var(--el-color-success, #67c23a); background: var(--el-color-success-light-9, #f0f9eb); padding: 2px 8px; border-radius: 4px; white-space: nowrap; }
.ai-model-detail-footer { display: flex; align-items: center; justify-content: space-between; gap: 8px; padding: 12px 0 0; border-top: 1px solid var(--el-border-color-lighter, #ebeef5); margin-top: 8px; min-width: 480px; }
.ai-model-detail-footer-left { display: flex; align-items: center; gap: 8px; }
.ai-model-detail-footer-right { display: flex; align-items: center; gap: 8px; }
.ai-model-test-result { display: inline-flex; align-items: center; gap: 4px; font-size: 12px; padding: 2px 8px; border-radius: 4px;
  &.is-success { color: var(--el-color-success, #67c23a); background: var(--el-color-success-light-9, #f0f9eb); }
  &.is-error { color: var(--el-color-danger, #f56c6c); background: var(--el-color-danger-light-9, #fef0f0); }
}
</style>
