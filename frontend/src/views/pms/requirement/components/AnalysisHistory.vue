<template>
  <div v-loading="loading">
    <el-empty v-if="!loading && analysisList.length === 0" description="暂无分析记录" />
    <el-collapse v-else v-model="activeNames">
      <el-collapse-item
        v-for="item in analysisList"
        :key="item.id"
        :name="item.id"
      >
        <template #title>
          <div style="display: flex; align-items: center; width: 100%; justify-content: space-between">
            <div>
              <span style="font-weight: 500">{{ item.create_time }}</span>
              <el-tag v-if="item.quality_score !== null" :type="getScoreType(item.quality_score)" size="small" style="margin-left: 8px">
                {{ item.quality_score }}分
              </el-tag>
              <el-tag v-for="t in (item.analysis_types || [])" :key="t" size="small" style="margin-left: 4px">
                {{ getTypeLabel(t) }}
              </el-tag>
            </div>
            <span style="color: #909399; font-size: 12px">{{ item.creator_name }}</span>
          </div>
        </template>
        <div class="analysis-detail">
          <p v-if="item.summary" style="color: #606266; margin-bottom: 10px">{{ item.summary }}</p>
          <div v-if="item.report" class="analysis-report" v-html="renderMarkdown(item.report)"></div>
          <div style="margin-top: 10px; display: flex; gap: 8px">
            <el-button size="small" @click="submitFeedback(item.id, 'useful')">有用</el-button>
            <el-button size="small" @click="submitFeedback(item.id, 'not_useful')">无用</el-button>
            <el-button size="small" type="warning" @click="submitFeedback(item.id, 'false_positive')">误报</el-button>
            <el-button size="small" type="danger" @click="submitFeedback(item.id, 'false_negative')">漏报</el-button>
          </div>
        </div>
      </el-collapse-item>
    </el-collapse>
  </div>
</template>

<script setup>
import { ref, watch, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { listAnalysis, addFeedback } from '@/api/pms/requirementAnalysis'

const props = defineProps({
  requirementId: String,
})

const loading = ref(false)
const analysisList = ref([])
const activeNames = ref([])

const typeLabels = {
  completeness: '完整性',
  consistency: '一致性',
  testability: '可测试性',
  implicit: '隐含需求',
  coverage: '覆盖度',
  risk: '风险',
  quality_score: '质量评分',
}

function getTypeLabel(type) {
  return typeLabels[type] || type
}

function getScoreType(score) {
  if (score >= 80) return 'success'
  if (score >= 60) return 'warning'
  return 'danger'
}

async function loadData() {
  if (!props.requirementId) return
  loading.value = true
  try {
    const res = await listAnalysis({ page: 1, limit: 20 })
    // Filter analyses that include this requirement
    const allItems = res.data?.results || res.data || []
    analysisList.value = allItems.filter(item => {
      const reqNames = item.requirement_names || item.requirements || []
      return reqNames.some(r => r.id === props.requirementId || r === props.requirementId)
    })
  } catch (e) {
    console.error('加载分析记录失败:', e)
  } finally {
    loading.value = false
  }
}

async function submitFeedback(analysisId, feedbackType) {
  try {
    await addFeedback({
      analysis: analysisId,
      requirement: props.requirementId,
      feedback_type: feedbackType,
    })
    ElMessage.success('反馈已提交')
  } catch (e) {
    ElMessage.error('反馈提交失败')
  }
}

function renderMarkdown(text) {
  if (!text) return ''
  let html = text
  html = html.replace(/```(\w*)\n([\s\S]*?)```/g, '<pre><code class="language-$1">$2</code></pre>')
  html = html.replace(/`([^`]+)`/g, '<code>$1</code>')
  html = html.replace(/^### (.+)$/gm, '<h4>$1</h4>')
  html = html.replace(/^## (.+)$/gm, '<h3>$1</h3>')
  html = html.replace(/^# (.+)$/gm, '<h2>$1</h2>')
  html = html.replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>')
  html = html.replace(/\*(.+?)\*/g, '<em>$1</em>')
  html = html.replace(/^- (.+)$/gm, '<li>$1</li>')
  html = html.replace(/\n\n/g, '</p><p>')
  html = '<p>' + html + '</p>'
  return html
}

watch(() => props.requirementId, () => {
  loadData()
}, { immediate: true })

onMounted(() => {
  loadData()
})
</script>

<style scoped>
.analysis-detail {
  padding: 10px;
}
.analysis-report {
  max-height: 400px;
  overflow-y: auto;
  padding: 12px;
  background: #fafafa;
  border: 1px solid #ebeef5;
  border-radius: 4px;
  line-height: 1.8;
  font-size: 14px;
}
.analysis-report :deep(h2) { margin: 15px 0 10px; font-size: 18px; }
.analysis-report :deep(h3) { margin: 12px 0 8px; font-size: 16px; }
.analysis-report :deep(h4) { margin: 10px 0 6px; font-size: 14px; }
.analysis-report :deep(pre) { background: #f0f2f5; padding: 10px; border-radius: 4px; overflow-x: auto; }
.analysis-report :deep(code) { background: #f0f2f5; padding: 2px 6px; border-radius: 3px; font-size: 13px; }
.analysis-report :deep(ul) { padding-left: 20px; }
.analysis-report :deep(li) { margin: 3px 0; }
</style>
