<template>
  <y-dialog @open="open" @close="handleClose" width="1000px" append-to-body>
    <!-- Phase 1: Select dimensions -->
    <div v-if="phase === 'config'">
      <el-form label-width="100px">
        <el-form-item label="分析维度">
          <el-checkbox-group v-model="selectedTypes">
            <el-checkbox label="completeness">完整性分析</el-checkbox>
            <el-checkbox label="consistency">一致性分析</el-checkbox>
            <el-checkbox label="testability">可测试性分析</el-checkbox>
            <el-checkbox label="implicit">隐含需求挖掘</el-checkbox>
            <el-checkbox label="coverage">覆盖度分析</el-checkbox>
            <el-checkbox label="risk">风险评估</el-checkbox>
            <el-checkbox label="quality_score">质量评分</el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item v-if="requirementIds?.length" label="分析范围">
          <el-tag>已选择 {{ requirementIds.length }} 条需求</el-tag>
        </el-form-item>
      </el-form>
      <div style="text-align: right; margin-top: 20px">
        <el-button @click="emit('update:modelValue', false)">取消</el-button>
        <el-button type="primary" :disabled="selectedTypes.length === 0" @click="startAnalysis">
          开始分析
        </el-button>
      </div>
    </div>

    <!-- Phase 2: Analyzing -->
    <div v-else-if="phase === 'analyzing'">
      <div style="margin-bottom: 10px; display: flex; justify-content: space-between; align-items: center">
        <span>正在分析中...</span>
        <el-button size="small" type="danger" @click="stopAnalysis">停止分析</el-button>
      </div>
      <el-progress :percentage="analysisProgress" :indeterminate="true" />
      <div style="margin-top: 15px; max-height: 500px; overflow-y: auto; padding: 10px; background: #f5f7fa; border-radius: 4px; font-size: 13px; line-height: 1.6; white-space: pre-wrap">{{ analysisContent }}</div>
    </div>

    <!-- Phase 3: Result -->
    <div v-else-if="phase === 'result'">
      <div style="margin-bottom: 10px; display: flex; justify-content: space-between; align-items: center">
        <span style="font-weight: bold">分析报告</span>
        <el-button size="small" @click="phase = 'config'">重新分析</el-button>
      </div>
      <div class="analysis-report" v-html="renderedReport"></div>
    </div>
  </y-dialog>
</template>

<script setup>
import { ref, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { smartAnalysis } from '@/api/tools/aiRequirement'

const props = defineProps({
  modelValue: Boolean,
  requirementIds: Array,
  productId: String,
})

const emit = defineEmits(['update:modelValue', 'success'])

const phase = ref('config')
const selectedTypes = ref(['completeness', 'testability', 'implicit', 'coverage', 'quality_score'])
const analysisProgress = ref(0)
const analysisContent = ref('')
const renderedReport = ref('')
let controller = null

function open() {
  phase.value = 'config'
  analysisProgress.value = 0
  analysisContent.value = ''
  renderedReport.value = ''
}

function handleClose() {
  stopAnalysis()
  emit('update:modelValue', false)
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

function startAnalysis() {
  const config = getAIConfig()
  if (!config.api_key) {
    ElMessage.error('未配置 API Key，请在AI助手中配置')
    return
  }

  phase.value = 'analyzing'
  analysisProgress.value = 10
  analysisContent.value = ''

  const data = {
    requirement_ids: props.requirementIds || [],
    product_id: props.productId || '',
    analysis_types: selectedTypes.value,
    config,
  }

  const result = smartAnalysis(
    data,
    (msg) => {
      if (msg.type === 'content') {
        analysisContent.value += msg.content || ''
      } else if (msg.type === 'thinking') {
        // Optionally show thinking content
      } else if (msg.type === 'tool_call') {
        analysisProgress.value = Math.min(analysisProgress.value + 10, 90)
      } else if (msg.type === 'done') {
        analysisProgress.value = 100
        renderedReport.value = renderMarkdown(analysisContent.value)
        setTimeout(() => {
          phase.value = 'result'
          emit('success')
        }, 500)
      } else if (msg.type === 'error') {
        ElMessage.error(msg.content || '分析失败')
        phase.value = 'config'
      }
    },
    () => {
      // onDone
      if (phase.value === 'analyzing') {
        renderedReport.value = renderMarkdown(analysisContent.value)
        phase.value = 'result'
        emit('success')
      }
    },
    (err) => {
      ElMessage.error(err || '分析失败')
      phase.value = 'config'
    }
  )

  controller = result.controller
}

function stopAnalysis() {
  if (controller) {
    controller.abort()
    controller = null
  }
  if (phase.value === 'analyzing') {
    renderedReport.value = renderMarkdown(analysisContent.value)
    if (analysisContent.value) {
      phase.value = 'result'
    } else {
      phase.value = 'config'
    }
  }
}

function renderMarkdown(text) {
  if (!text) return ''
  let html = text
  // Code blocks
  html = html.replace(/```(\w*)\n([\s\S]*?)```/g, '<pre><code class="language-$1">$2</code></pre>')
  // Inline code
  html = html.replace(/`([^`]+)`/g, '<code>$1</code>')
  // Headers
  html = html.replace(/^### (.+)$/gm, '<h4>$1</h4>')
  html = html.replace(/^## (.+)$/gm, '<h3>$1</h3>')
  html = html.replace(/^# (.+)$/gm, '<h2>$1</h2>')
  // Bold
  html = html.replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>')
  // Italic
  html = html.replace(/\*(.+?)\*/g, '<em>$1</em>')
  // Unordered lists
  html = html.replace(/^- (.+)$/gm, '<li>$1</li>')
  html = html.replace(/(<li>.*<\/li>\n?)+/g, '<ul>$&</ul>')
  // Paragraphs
  html = html.replace(/\n\n/g, '</p><p>')
  html = '<p>' + html + '</p>'
  return html
}
</script>

<style scoped>
.analysis-report {
  max-height: 600px;
  overflow-y: auto;
  padding: 15px;
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 4px;
  line-height: 1.8;
  font-size: 14px;
}
.analysis-report :deep(h2) { margin: 15px 0 10px; font-size: 18px; }
.analysis-report :deep(h3) { margin: 12px 0 8px; font-size: 16px; }
.analysis-report :deep(h4) { margin: 10px 0 6px; font-size: 14px; }
.analysis-report :deep(pre) { background: #f5f7fa; padding: 10px; border-radius: 4px; overflow-x: auto; }
.analysis-report :deep(code) { background: #f5f7fa; padding: 2px 6px; border-radius: 3px; font-size: 13px; }
.analysis-report :deep(ul) { padding-left: 20px; }
.analysis-report :deep(li) { margin: 3px 0; }
</style>
