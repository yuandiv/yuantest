<template>
  <y-dialog @open="open" @close="emit('update:modelValue', false)" width="1100px" append-to-body>
    <!-- Phase 1: Upload & Parse -->
    <div v-if="phase === 'upload'">
      <el-form label-width="100px">
        <el-form-item label="选择文件">
          <el-upload
            ref="uploadRef"
            :auto-upload="false"
            :limit="1"
            accept=".xlsx,.xls,.csv,.json,.txt,.md,.docx,.pdf"
            :on-change="handleFileChange"
            :on-remove="handleFileRemove"
          >
            <el-button type="primary">选择文件</el-button>
            <template #tip>
              <div class="el-upload__tip">支持 xlsx/xls/csv/json/txt/md/docx/pdf 格式</div>
            </template>
          </el-upload>
        </el-form-item>
        <el-form-item label="所属产品">
          <y-select v-model="form.product_id" placeholder="请选择产品" :optionsFunc="listProduct" />
        </el-form-item>
        <el-form-item label="AI补全">
          <el-switch v-model="form.ai_enrich" active-text="开启" inactive-text="关闭" />
          <span style="margin-left: 10px; color: #909399; font-size: 12px">自动补全空缺的需求描述和验收标准</span>
        </el-form-item>
      </el-form>
      <div v-if="parseProgress" style="margin-top: 10px">
        <el-progress :percentage="parseProgress" :status="parseStatus" />
        <p style="color: #909399; font-size: 12px; margin-top: 5px">{{ parseMessage }}</p>
      </div>
      <div style="text-align: right; margin-top: 20px">
        <el-button @click="emit('update:modelValue', false)">取消</el-button>
        <el-button type="primary" :loading="parsing" :disabled="!form.file || !form.product_id" @click="startParse">
          开始解析
        </el-button>
      </div>
    </div>

    <!-- Phase 2: Preview & Confirm -->
    <div v-else-if="phase === 'preview'">
      <div style="margin-bottom: 10px; display: flex; justify-content: space-between; align-items: center">
        <span>共提取 {{ requirements.length }} 条需求，其中 <el-tag type="warning" size="small">AI补全</el-tag> 标记的字段为AI自动生成</span>
        <el-button size="small" @click="phase = 'upload'">重新上传</el-button>
      </div>
      <el-table :data="requirements" border size="small" max-height="400" style="width: 100%">
        <el-table-column type="index" label="#" width="50" />
        <el-table-column prop="name" label="需求名称" min-width="150">
          <template #default="{ row }">
            <el-input v-model="row.name" size="small" />
          </template>
        </el-table-column>
        <el-table-column prop="desc" label="需求描述" min-width="200">
          <template #default="{ row, $index }">
            <el-input v-model="row.desc" type="textarea" :rows="2" size="small"
              :class="{ 'ai-enriched': isAiEnriched($index, 'desc') }" />
          </template>
        </el-table-column>
        <el-table-column prop="criteria" label="验收标准" min-width="200">
          <template #default="{ row, $index }">
            <el-input v-model="row.criteria" type="textarea" :rows="2" size="small"
              :class="{ 'ai-enriched': isAiEnriched($index, 'criteria') }" />
          </template>
        </el-table-column>
        <el-table-column prop="priority" label="优先级" width="100">
          <template #default="{ row }">
            <el-select v-model="row.priority" size="small">
              <el-option label="紧急" value="0" />
              <el-option label="高" value="1" />
              <el-option label="中" value="2" />
              <el-option label="低" value="3" />
            </el-select>
          </template>
        </el-table-column>
        <el-table-column label="重复" width="100" v-if="duplicates.length > 0">
          <template #default="{ row }">
            <el-tag v-if="getDuplicate(row.name)" type="warning" size="small">重复</el-tag>
          </template>
        </el-table-column>
      </el-table>

      <!-- Duplicate handling -->
      <div v-if="duplicates.length > 0" style="margin-top: 10px">
        <p style="color: #E6A23C; font-size: 13px">检测到 {{ duplicates.length }} 个可能重复的需求：</p>
        <div v-for="dup in duplicates" :key="dup.new_name" style="margin-top: 5px; display: flex; align-items: center">
          <span style="width: 200px">{{ dup.new_name }}</span>
          <span style="color: #909399; margin: 0 10px">→ 与已有需求 "{{ dup.existing_name }}" 相似度 {{ (dup.similarity * 100).toFixed(0) }}%</span>
          <el-radio-group v-model="duplicateActions[dup.new_name]" size="small">
            <el-radio-button value="create">新建</el-radio-button>
            <el-radio-button value="skip">跳过</el-radio-button>
            <el-radio-button value="override">覆盖</el-radio-button>
          </el-radio-group>
        </div>
      </div>

      <div style="text-align: right; margin-top: 20px">
        <el-button @click="phase = 'upload'">上一步</el-button>
        <el-button type="primary" :loading="confirming" @click="startConfirm">
          确认导入 ({{ requirements.length }} 条)
        </el-button>
      </div>
    </div>

    <!-- Import Result -->
    <div v-else-if="phase === 'result'">
      <el-result icon="success" title="导入完成" :sub-title="`成功 ${importResult.success} 条，跳过 ${importResult.skipped} 条，失败 ${importResult.failed} 条`">
        <template #extra>
          <el-button type="primary" @click="emit('update:modelValue', false)">完成</el-button>
        </template>
      </el-result>
    </div>
  </y-dialog>
</template>

<script setup>
import { ref, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { smartImportParse, smartImportConfirm } from '@/api/tools/aiRequirement'
import { listProduct } from '@/api/pms/product'

const props = defineProps({
  modelValue: Boolean,
  productId: String,
})

const emit = defineEmits(['update:modelValue', 'success'])

const phase = ref('upload')
const parsing = ref(false)
const confirming = ref(false)
const parseProgress = ref(0)
const parseStatus = ref('')
const parseMessage = ref('')
const requirements = ref([])
const aiEnrichedFields = ref({})
const duplicates = ref([])
const duplicateActions = ref({})
const previewToken = ref('')
const importResult = ref({ success: 0, failed: 0, skipped: 0 })
const uploadRef = ref(null)

const form = ref({
  file: null,
  product_id: props.productId || '',
  ai_enrich: true,
})

function open() {
  phase.value = 'upload'
  parsing.value = false
  confirming.value = false
  parseProgress.value = 0
  parseStatus.value = ''
  parseMessage.value = ''
  requirements.value = []
  aiEnrichedFields.value = {}
  duplicates.value = []
  duplicateActions.value = {}
  previewToken.value = ''
  form.value = {
    file: null,
    product_id: props.productId || '',
    ai_enrich: true,
  }
}

function handleFileChange(file) {
  form.value.file = file.raw
}

function handleFileRemove() {
  form.value.file = null
}

function isAiEnriched(index, field) {
  return aiEnrichedFields.value[String(index)]?.includes(field)
}

function getDuplicate(name) {
  return duplicates.value.find(d => d.new_name === name)
}

function getAIConfig() {
  try {
    const config = JSON.parse(localStorage.getItem('ai_config') || '{}')
    return {
      api_key: config.api_key || '',
      api_url: config.api_url || '',
      model: config.model || 'gpt-4o',
    }
  } catch {
    return { api_key: '', api_url: '', model: 'gpt-4o' }
  }
}

function startParse() {
  if (!form.value.file) {
    ElMessage.warning('请选择文件')
    return
  }
  if (!form.value.product_id) {
    ElMessage.warning('请选择产品')
    return
  }

  const config = getAIConfig()
  if (!config.api_key) {
    ElMessage.error('未配置 API Key，请在AI助手中配置')
    return
  }

  parsing.value = true
  parseProgress.value = 10
  parseStatus.value = ''
  parseMessage.value = '正在解析文件...'

  const formData = new FormData()
  formData.append('file', form.value.file)
  formData.append('product_id', form.value.product_id)
  formData.append('action', 'parse')
  formData.append('config', JSON.stringify(config))
  formData.append('options', JSON.stringify({ ai_enrich: form.value.ai_enrich }))

  smartImportParse(
    formData,
    (msg) => {
      if (msg.type === 'parse_start') {
        parseProgress.value = 20
        parseMessage.value = `正在解析: ${msg.filename}`
      } else if (msg.type === 'parse_progress') {
        parseProgress.value = 40
        parseMessage.value = msg.content
      } else if (msg.type === 'template_match') {
        parseProgress.value = 50
        parseMessage.value = `模板匹配: ${msg.fields?.join(', ') || '无'}`
      } else if (msg.type === 'extract_result') {
        parseProgress.value = 80
        requirements.value = msg.requirements || []
        aiEnrichedFields.value = msg.ai_enriched_fields || {}
        parseMessage.value = `提取到 ${requirements.value.length} 条需求`
      } else if (msg.type === 'duplicate_check') {
        parseProgress.value = 90
        duplicates.value = msg.duplicates || []
        // Default: create for all duplicates
        duplicates.value.forEach(d => {
          duplicateActions.value[d.new_name] = 'create'
        })
      } else if (msg.type === 'done') {
        parseProgress.value = 100
        parseStatus.value = 'success'
        parseMessage.value = '解析完成'
        previewToken.value = msg.preview_token
        parsing.value = false
        setTimeout(() => {
          phase.value = 'preview'
        }, 500)
      } else if (msg.type === 'error') {
        parseStatus.value = 'exception'
        parseMessage.value = msg.content || '解析失败'
        parsing.value = false
        ElMessage.error(msg.content || '解析失败')
      }
    },
    () => {
      if (parseStatus.value !== 'success') {
        parseStatus.value = 'exception'
        parseMessage.value = '解析异常'
      }
      parsing.value = false
    },
    (err) => {
      parseStatus.value = 'exception'
      parseMessage.value = err
      parsing.value = false
      ElMessage.error(err || '解析失败')
    }
  )
}

async function startConfirm() {
  confirming.value = true
  try {
    const res = await smartImportConfirm({
      preview_token: previewToken.value,
      requirements: requirements.value,
      duplicate_actions: duplicateActions.value,
    })
    importResult.value = res.data || { success: 0, failed: 0, skipped: 0 }
    phase.value = 'result'
    emit('success')
  } catch (e) {
    ElMessage.error('导入失败: ' + (e.msg || e.message || '未知错误'))
  } finally {
    confirming.value = false
  }
}
</script>

<style scoped>
.ai-enriched :deep(.el-textarea__inner) {
  background-color: #ecf5ff;
  border-color: #b3d8ff;
}
</style>
