<template>
  <y-dialog v-model="visible" title="AI 助手设置" width="800px" maxhight="70vh" append-to-body>
    <div class="ai-setting-layout">
      <div class="ai-setting-menu">
        <div v-for="tab in settingTabs" :key="tab.name" class="ai-setting-menu-item"
          :class="{ 'is-active': activeTab === tab.name }" @click="activeTab = tab.name">
          <el-tooltip :content="tab.label" placement="right" :show-after="200">
            <span class="ai-setting-menu-icon"><el-icon :size="16"><component :is="tab.icon" /></el-icon></span>
          </el-tooltip>
        </div>
      </div>
      <div class="ai-setting-content">
        <transition name="ai-fade-slide" mode="out-in">
          <Model v-if="activeTab === 'model'" :settings="settings" />
          <MCP v-else-if="activeTab === 'mcp'" :mcp-configs="mcpConfigs" :mcp-status="mcpStatus" :mcp-status-loading="mcpStatusLoading"
            @refresh-status="loadMCPStatus" @add-manual="mcpAddVisible = true" @add-json="mcpJsonVisible = true; mcpJsonText = ''; mcpJsonError = ''"
            @toggle="handleToggleMCP" @delete="handleDeleteMCP" />
          <Agents v-else-if="activeTab === 'agents'" :agent-configs="agentConfigs" :knowledge-bases="knowledgeBases" :agent-bindings="agentBindings"
            @update-agent="handleUpdateAgentConfig" @toggle-kb-agent="handleToggleKbAgent"
            @add-agent="handleAddAgentConfig" @delete-agent="handleDeleteAgentConfig" />
          <Skills v-else-if="activeTab === 'skills'" :skill-configs="skillConfigs"
            @add="showSkillAddDialog" @edit="handleEditSkill" @toggle="handleToggleSkill" @delete="handleDeleteSkill" />
          <Knowledge v-else-if="activeTab === 'knowledge'" :knowledge-bases="knowledgeBases" :agent-bindings="agentBindings" :agent-configs="agentConfigs" :embedding-models="embeddingModels"
            @refresh="loadKnowledgeBases(); loadAgentBindings()" @toggle-kb-agent="handleToggleKbAgent"
            @add-kb="loadEmbeddingModels(); kbAddVisible = true" @edit-kb="handleEditKb"
            @add-url="openKbUrlDialog" @add-text="openKbTextDialog" @add-file="openKbFileDialog" />
        </transition>
      </div>
    </div>
  </y-dialog>

  <!-- MCP 手动添加对话框 -->
  <y-dialog v-model="mcpAddVisible" width="520px" maxhight="auto" append-to-body>
    <template #title>添加 MCP 服务器</template>
    <el-form :model="mcpForm" label-width="100px" label-position="left" class="ai-mcp-add-form">
      <el-form-item label="传输类型">
        <div class="ai-auth-type-group">
          <span class="ai-auth-type-btn" :class="{ 'is-active': mcpForm.transport_type === 'http' }" @click="mcpForm.transport_type = 'http'">HTTP</span>
          <span class="ai-auth-type-btn" :class="{ 'is-active': mcpForm.transport_type === 'stdio' }" @click="mcpForm.transport_type = 'stdio'">STDIO</span>
        </div>
      </el-form-item>
      <el-form-item label="名称"><el-input v-model="mcpForm.name" placeholder="my-mcp-server" /></el-form-item>
      <template v-if="mcpForm.transport_type === 'http'">
        <el-form-item label="服务器 URL"><el-input v-model="mcpForm.server_url" placeholder="http://localhost:3000" /></el-form-item>
        <el-form-item label="认证类型">
          <div class="ai-auth-type-group">
            <span v-for="opt in authTypeOptions" :key="opt.value" class="ai-auth-type-btn" :class="{ 'is-active': mcpForm.auth_type === opt.value }" @click="mcpForm.auth_type = opt.value">{{ opt.label }}</span>
          </div>
        </el-form-item>
        <el-form-item v-if="mcpForm.auth_type !== 'none'" label="认证令牌"><el-input v-model="mcpForm.auth_token" type="password" show-password /></el-form-item>
      </template>
      <template v-if="mcpForm.transport_type === 'stdio'">
        <el-form-item label="启动命令"><el-input v-model="mcpForm.command" placeholder="npx" /></el-form-item>
        <el-form-item label="参数"><el-select v-model="mcpForm.args" multiple filterable allow-create default-first-option placeholder="输入参数后回车" style="width: 100%" /></el-form-item>
        <el-form-item label="环境变量"><el-input v-model="mcpForm.envText" type="textarea" :rows="2" placeholder='{"KEY": "value"}' /></el-form-item>
      </template>
      <el-form-item label="描述"><el-input v-model="mcpForm.description" placeholder="可选，描述此 MCP 服务器的用途" /></el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="mcpAddVisible = false">取消</el-button>
      <el-button type="primary" @click="handleAddMCPConfig">添加</el-button>
    </template>
  </y-dialog>

  <!-- MCP JSON 导入对话框 -->
  <el-dialog v-model="mcpJsonVisible" title="JSON 导入" width="520px" append-to-body>
    <div class="ai-mcp-json-hint">请从 MCP Servers 的介绍页面复制配置 JSON，并粘贴到输入框中。</div>
    <el-input v-model="mcpJsonText" type="textarea" :rows="8" placeholder='{"mcpServers": {"server-name": {"command": "npx", "args": [...]}}}' />
    <div v-if="mcpJsonError" class="ai-mcp-json-error">{{ mcpJsonError }}</div>
    <template #footer>
      <el-button @click="mcpJsonVisible = false">取消</el-button>
      <el-button type="primary" @click="handleImportMCPJson" :loading="mcpJsonLoading">导入</el-button>
    </template>
  </el-dialog>

  <!-- Skill 添加/编辑对话框 -->
  <el-dialog v-model="skillEditVisible" :title="skillEditForm.id ? '编辑技能' : '添加技能'" width="560px" append-to-body>
    <el-form :model="skillEditForm" label-width="90px" label-position="left">
      <el-form-item label="名称"><el-input v-model="skillEditForm.name" placeholder="skill-name" :disabled="!!skillEditForm.is_builtin" /></el-form-item>
      <el-form-item label="描述"><el-input v-model="skillEditForm.description" placeholder="简短描述此技能的用途" /></el-form-item>
      <el-form-item label="版本号"><el-input v-model="skillEditForm.version" placeholder="1.0.0" style="width: 160px" /></el-form-item>
      <el-form-item label="排序权重"><el-input-number v-model="skillEditForm.order" :min="0" :max="999" controls-position="right" style="width: 160px" /></el-form-item>
      <el-form-item label="关联智能体">
        <el-select v-model="skillEditForm.agent_ids" multiple placeholder="选择可使用此技能的智能体" style="width: 100%">
          <el-option v-for="agent in agentConfigs" :key="agent.id" :label="agent.name" :value="agent.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="Skill 指令"><el-input v-model="skillEditForm.prompt" type="textarea" :rows="8" placeholder="输入给 AI 的指令内容（支持 Markdown）" /></el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="skillEditVisible = false">取消</el-button>
      <el-button type="primary" @click="handleSaveSkill">保存</el-button>
    </template>
  </el-dialog>

  <!-- 新建/编辑知识库对话框 -->
  <y-dialog v-model="kbAddVisible" width="520px" maxhight="auto" append-to-body>
    <template #title>{{ kbEditTarget ? '编辑知识库' : '新建知识库' }}</template>
    <el-form :model="kbAddForm" label-width="90px" label-position="left">
      <el-form-item label="名称"><el-input v-model="kbAddForm.name" placeholder="知识库名称" /></el-form-item>
      <el-form-item label="描述"><el-input v-model="kbAddForm.description" type="textarea" :rows="2" placeholder="可选，描述知识库用途" /></el-form-item>
      <el-form-item label="嵌入模型">
        <el-select v-model="kbAddForm.embedding_model_config" placeholder="选择嵌入模型（可选）" clearable style="width: 100%">
          <el-option v-for="m in embeddingModels" :key="m.id" :label="m.name" :value="m.id">
            <span>{{ m.name }}</span>
            <span class="ai-form-option-tip"> — {{ m.model_name }}</span>
          </el-option>
        </el-select>
        <div class="ai-form-tip">在"模型"标签页中统一管理嵌入模型配置</div>
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="kbAddVisible = false">取消</el-button>
      <el-button type="primary" @click="handleCreateKnowledgeBase">{{ kbEditTarget ? '保存' : '创建' }}</el-button>
    </template>
  </y-dialog>

  <!-- 添加 URL 对话框 -->
  <y-dialog v-model="kbUrlVisible" width="520px" maxhight="auto" append-to-body>
    <template #title>添加 URL</template>
    <el-form :model="kbUrlForm" label-width="90px" label-position="left">
      <el-form-item label="URL"><el-input v-model="kbUrlForm.url" placeholder="https://example.com/docs" /></el-form-item>
      <el-form-item label="标题"><el-input v-model="kbUrlForm.title" placeholder="可选，默认使用 URL" /></el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="kbUrlVisible = false">取消</el-button>
      <el-button type="primary" @click="handleAddFromUrl">添加</el-button>
    </template>
  </y-dialog>

  <!-- 添加文本对话框 -->
  <y-dialog v-model="kbTextVisible" width="520px" maxhight="auto" append-to-body>
    <template #title>添加文本</template>
    <el-form :model="kbTextForm" label-width="90px" label-position="left">
      <el-form-item label="标题"><el-input v-model="kbTextForm.title" placeholder="文档标题" /></el-form-item>
      <el-form-item label="内容"><el-input v-model="kbTextForm.text" type="textarea" :rows="6" placeholder="输入文档内容" /></el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="kbTextVisible = false">取消</el-button>
      <el-button type="primary" @click="handleAddFromText">添加</el-button>
    </template>
  </y-dialog>

  <!-- 添加文件对话框 -->
  <y-dialog v-model="kbFileVisible" width="520px" maxhight="auto" append-to-body>
    <template #title>添加文件</template>
    <el-form label-width="90px" label-position="left">
      <el-form-item label="文件">
        <el-upload ref="kbFileUploadRef" :auto-upload="false" :show-file-list="true" :limit="1"
          accept=".txt,.md,.pdf,.docx,.doc,.json,.csv,.py,.js,.ts,.html,.css,.xml,.yaml,.yml,.log" @change="handleFileChange">
          <template #trigger>
            <el-button type="default"><el-icon :size="12" style="margin-right: 4px"><Upload /></el-icon>选择文件</el-button>
          </template>
          <template #tip><div class="ai-form-tip" style="margin-top: 4px;">支持 .txt .md .pdf .docx .json .csv 等常见文本格式</div></template>
        </el-upload>
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="kbFileVisible = false">取消</el-button>
      <el-button type="primary" :disabled="!kbFileForm.file" :loading="kbFileUploading" @click="handleAddFromFile">添加</el-button>
    </template>
  </y-dialog>
</template>

<script setup>
import { ref, reactive, watch, computed } from "vue"
import { Setting, Monitor, Connection, Plus, Delete, CircleClose, Warning, Lock, Refresh, Edit, MagicStick, Collection, Upload } from "@element-plus/icons-vue"
import { listMCPConfigs, addMCPConfig, updateMCPConfig, delMCPConfig, getMCPStatus, importMCPJson, listSkillConfigs, addSkillConfig, updateSkillConfig, deleteSkillConfig } from "@/api/tools/ai"
import { listKnowledgeBases, addKnowledgeBase, updateKnowledgeBase, deleteKnowledgeBase, listAgentBindings, addAgentBinding, deleteAgentBinding, addFromUrl, addFromText, addFromFile } from "@/api/tools/knowledge"
import request from "@/utils/request"
import Model from "./Model.vue"
import MCP from "./MCP.vue"
import Agents from "./Agents.vue"
import Skills from "./Skills.vue"
import Knowledge from "./Knowledge.vue"

const props = defineProps({
  modelValue: { type: Boolean, default: false },
  settings: { type: Object, required: true },
})
const emit = defineEmits(["update:modelValue"])

const visible = computed({ get: () => props.modelValue, set: v => emit("update:modelValue", v) })
const activeTab = ref("model")
const settingTabs = [
  { name: "model", label: "模型", icon: "Monitor" },
  { name: "mcp", label: "MCP", icon: "Connection" },
  { name: "agents", label: "智能体", icon: "Setting" },
  { name: "skills", label: "技能", icon: "MagicStick" },
  { name: "knowledge", label: "知识库", icon: "Collection" },
]
const tokenPresets = [1024, 2048, 4096, 8192]
const authTypeOptions = [
  { label: "无认证", value: "none" },
  { label: "Bearer", value: "bearer" },
  { label: "API Key", value: "apikey" },
]

// ===== MCP =====
const mcpConfigs = ref([])
const mcpAddVisible = ref(false)
const mcpStatus = ref(null)
const mcpStatusLoading = ref(false)
const mcpJsonVisible = ref(false)
const mcpJsonText = ref("")
const mcpJsonError = ref("")
const mcpJsonLoading = ref(false)
const mcpForm = reactive({ name: "", transport_type: "http", server_url: "", auth_type: "none", auth_token: "", command: "", args: [], envText: "", description: "" })

// ===== Agents =====
const agentConfigs = ref([])

// ===== Skills =====
const skillConfigs = ref([])
const skillEditVisible = ref(false)
const skillEditForm = reactive({ id: null, name: "", description: "", prompt: "", enabled: true, is_builtin: false, version: "1.0.0", order: 0, agent_ids: [] })

// ===== Knowledge =====
const knowledgeBases = ref([])
const agentBindings = ref([])
const kbAddVisible = ref(false)
const kbEditTarget = ref(null)
const kbAddForm = reactive({ name: "", description: "", embedding_model_config: null })
const embeddingModels = ref([])
const kbUrlVisible = ref(false)
const kbUrlForm = reactive({ url: "", title: "" })
const kbTextVisible = ref(false)
const kbTextForm = reactive({ title: "", text: "" })
const kbFileVisible = ref(false)
const kbFileForm = reactive({ file: null })
const kbFileUploading = ref(false)
const kbDialogKbId = ref("")

// ===== Loaders =====
async function loadMCPConfigs() { try { const res = await listMCPConfigs(); mcpConfigs.value = res.data || [] } catch (e) { /* ignore */ } }
async function loadMCPStatus() { mcpStatusLoading.value = true; try { const res = await getMCPStatus(); mcpStatus.value = res.data || null } catch (e) { /* ignore */ } finally { mcpStatusLoading.value = false } }
async function loadAgentConfigs() { try { const res = await request({ url: "/tools/ai/agent_configs/", method: "get" }); agentConfigs.value = res.data || [] } catch (e) { /* ignore */ } }
async function loadSkillConfigs() { try { const res = await listSkillConfigs(); skillConfigs.value = res.data || [] } catch (e) { /* ignore */ } }
async function loadKnowledgeBases() { try { const res = await listKnowledgeBases(); knowledgeBases.value = res.data || [] } catch (e) { /* ignore */ } }
async function loadAgentBindings() { try { const res = await listAgentBindings(); agentBindings.value = res.data || [] } catch (e) { /* ignore */ } }
async function loadEmbeddingModels() { try { const res = await request({ url: "/tools/ai/model_configs/", method: "get" }); embeddingModels.value = (res.data || []).filter(m => { const t = m.model_type; return t && (Array.isArray(t) ? t.includes('embedding') : String(t).includes('embedding')) }) } catch (e) { /* ignore */ } }

// ===== MCP Handlers =====
async function handleAddMCPConfig() {
  try {
    const data = { name: mcpForm.name, transport_type: mcpForm.transport_type, description: mcpForm.description }
    if (mcpForm.transport_type === "http") { data.server_url = mcpForm.server_url; data.auth_type = mcpForm.auth_type; data.auth_token = mcpForm.auth_token }
    else { data.command = mcpForm.command; data.args = mcpForm.args; if (mcpForm.envText) { try { data.env = JSON.parse(mcpForm.envText) } catch (e) { /* ignore */ } } }
    await addMCPConfig(data); mcpAddVisible.value = false; loadMCPConfigs(); loadMCPStatus()
  } catch (e) { /* ignore */ }
}
async function handleImportMCPJson() {
  mcpJsonError.value = ""
  try {
    const parsed = JSON.parse(mcpJsonText.value)
    if (!parsed.mcpServers || typeof parsed.mcpServers !== "object") { mcpJsonError.value = "配置 JSON 必须包含 'mcpServers' 对象"; return }
    mcpJsonLoading.value = true; await importMCPJson(parsed); mcpJsonVisible.value = false; loadMCPConfigs(); loadMCPStatus()
  } catch (e) { mcpJsonError.value = e instanceof SyntaxError ? `JSON 格式错误: ${e.message}` : `导入失败: ${e.message || "未知错误"}` }
  finally { mcpJsonLoading.value = false }
}
async function handleToggleMCP(config) {
  try { await updateMCPConfig(config.id, { name: config.name, transport_type: config.transport_type, server_url: config.server_url, auth_type: config.auth_type, enabled: config.enabled, command: config.command, args: config.args, env: config.env, description: config.description, source: config.source }); loadMCPStatus() }
  catch (e) { config.enabled = !config.enabled }
}
async function handleDeleteMCP(config) { try { const { proxy } = getCurrentInstance(); await proxy.$modal.confirm(`确认删除 MCP 服务器"${config.name}"？`); await delMCPConfig(config.id); loadMCPConfigs(); loadMCPStatus() } catch (e) { /* user cancel */ } }

// ===== Agent Handlers =====
async function handleUpdateAgentConfig(data) {
  try { await request({ url: `/tools/ai/agent_configs/${data.id}/`, method: "put", data: { name: data.name, description: data.description, max_rounds: data.max_rounds, max_iterations: data.max_iterations, max_tokens: data.max_tokens, temperature: data.temperature, enabled: data.enabled, system_prompt: data.system_prompt } }) } catch (e) { /* ignore */ }
}
async function handleAddAgentConfig(data) {
  try { await request({ url: "/tools/ai/agent_configs/", method: "post", data: { name: data.name, description: data.description, max_rounds: data.max_rounds, max_iterations: data.max_iterations, max_tokens: data.max_tokens, temperature: data.temperature, system_prompt: data.system_prompt } }); loadAgentConfigs() } catch (e) { /* ignore */ }
}
async function handleDeleteAgentConfig(id) {
  try { await request({ url: `/tools/ai/agent_configs/${id}/`, method: "delete" }); loadAgentConfigs() } catch (e) { /* ignore */ }
}

// ===== Skill Handlers =====
function showSkillAddDialog() { Object.assign(skillEditForm, { id: null, name: "", description: "", prompt: "", enabled: true, is_builtin: false, version: "1.0.0", order: 0, agent_ids: [] }); skillEditVisible.value = true }
function handleEditSkill(skill) { Object.assign(skillEditForm, { id: skill.id, name: skill.name, description: skill.description, prompt: skill.prompt, enabled: skill.enabled, is_builtin: skill.is_builtin, version: skill.version, order: skill.order, agent_ids: skill.agent_ids || [] }); skillEditVisible.value = true }
async function handleToggleSkill(skill) { try { await updateSkillConfig(skill.id, { name: skill.name, description: skill.description, prompt: skill.prompt, enabled: skill.enabled, version: skill.version, order: skill.order, agent_ids: skill.agent_ids || [] }) } catch (e) { skill.enabled = !skill.enabled } }
async function handleDeleteSkill(skill) { try { const { proxy } = getCurrentInstance(); await proxy.$modal.confirm(`确认删除技能"${skill.name}"？`); await deleteSkillConfig(skill.id); loadSkillConfigs() } catch (e) { /* user cancel */ } }
async function handleSaveSkill() {
  try {
    const data = { name: skillEditForm.name, description: skillEditForm.description, prompt: skillEditForm.prompt, enabled: skillEditForm.enabled, version: skillEditForm.version, order: skillEditForm.order, agent_ids: skillEditForm.agent_ids }
    if (skillEditForm.id) { await updateSkillConfig(skillEditForm.id, data) } else { await addSkillConfig(data) }
    skillEditVisible.value = false; loadSkillConfigs()
  } catch (e) { /* ignore */ }
}

// ===== Knowledge Handlers =====
function handleEditKb(kb) {
  kbEditTarget.value = kb
  kbAddForm.name = kb.name
  kbAddForm.description = kb.description || ''
  kbAddForm.embedding_model_config = kb.embedding_model_config || null
  loadEmbeddingModels()
  kbAddVisible.value = true
}
async function handleCreateKnowledgeBase() {
  if (!kbAddForm.name.trim()) return
  try {
    const data = { name: kbAddForm.name, description: kbAddForm.description }
    if (kbAddForm.embedding_model_config) {
      data.embedding_model_config = kbAddForm.embedding_model_config
    }
    if (kbEditTarget.value) {
      await updateKnowledgeBase(kbEditTarget.value.id, data)
    } else {
      await addKnowledgeBase(data)
    }
    kbAddVisible.value = false
    kbEditTarget.value = null
    kbAddForm.name = ""
    kbAddForm.description = ""
    kbAddForm.embedding_model_config = null
    loadKnowledgeBases()
  } catch (e) { /* ignore */ }
}
async function handleToggleKbAgent(kbId, agentId) {
  const existing = agentBindings.value.find(b => String(b.knowledge_base) === String(kbId) && String(b.agent_config) === String(agentId))
  try { if (existing) { await deleteAgentBinding(existing.id) } else { await addAgentBinding({ knowledge_base: kbId, agent_config: agentId, search_mode: "auto", priority: 0 }) }; loadAgentBindings() } catch (e) { /* ignore */ }
}
function openKbUrlDialog(kbId) { kbDialogKbId.value = kbId; kbUrlForm.url = ""; kbUrlForm.title = ""; kbUrlVisible.value = true }
function openKbTextDialog(kbId) { kbDialogKbId.value = kbId; kbTextForm.title = ""; kbTextForm.text = ""; kbTextVisible.value = true }
function openKbFileDialog(kbId) { kbDialogKbId.value = kbId; kbFileForm.file = null; kbFileVisible.value = true }
async function handleAddFromUrl() { if (!kbDialogKbId.value || !kbUrlForm.url) return; try { await addFromUrl({ knowledge_base_id: kbDialogKbId.value, url: kbUrlForm.url, title: kbUrlForm.title || kbUrlForm.url }); kbUrlVisible.value = false; kbUrlForm.url = ""; kbUrlForm.title = ""; await loadKnowledgeBases() } catch (e) { /* ignore */ } }
async function handleAddFromText() { if (!kbDialogKbId.value || !kbTextForm.text) return; try { await addFromText({ knowledge_base_id: kbDialogKbId.value, title: kbTextForm.title || "未命名文档", text: kbTextForm.text }); kbTextVisible.value = false; kbTextForm.title = ""; kbTextForm.text = ""; await loadKnowledgeBases() } catch (e) { /* ignore */ } }
function handleFileChange(uploadFile) { kbFileForm.file = uploadFile.raw || null }
async function handleAddFromFile() {
  if (!kbDialogKbId.value || !kbFileForm.file) return; kbFileUploading.value = true
  try { const formData = new FormData(); formData.append("knowledge_base_id", kbDialogKbId.value); formData.append("file", kbFileForm.file); await addFromFile(formData); kbFileVisible.value = false; kbFileForm.file = null; const { proxy } = getCurrentInstance(); proxy.$modal.msgSuccess("文件添加成功，正在处理中..."); await loadKnowledgeBases() } catch (e) { /* ignore */ }
  finally { kbFileUploading.value = false }
}

// ===== Init =====
watch(visible, (val) => { if (val) { loadMCPConfigs(); loadMCPStatus(); loadAgentConfigs(); loadSkillConfigs(); loadKnowledgeBases(); loadAgentBindings(); loadEmbeddingModels() } })
</script>

<style lang="scss">
.ai-setting-layout { display: flex; min-height: 320px; }
.ai-setting-menu { width: 48px; border-right: 1px solid var(--el-border-color-lighter, #ebeef5); padding: 12px 0; flex-shrink: 0; display: flex; flex-direction: column; align-items: stretch; gap: 2px; }
.ai-setting-menu-item { display: flex; align-items: center; padding: 4px; font-size: 14px; color: var(--el-text-color-regular); cursor: pointer; border-radius: 6px; transition: all 0.25s ease; position: relative;
  &:hover { background: var(--el-fill-color-light, #f0f2f5); color: var(--el-color-primary, #409eff); }
  &.is-active { background: var(--el-color-primary-light-9, #ecf5ff); color: var(--el-color-primary, #409eff); font-weight: 600;
    &::before { content: ""; position: absolute; left: 0; top: 50%; transform: translateY(-50%); width: 3px; height: 20px; border-radius: 0 3px 3px 0; background: var(--el-color-primary, #409eff); }
    .ai-setting-menu-icon { background: var(--el-color-primary, #409eff); color: #fff; }
  }
}
.ai-setting-menu-icon { width: 32px; height: 32px; border-radius: 6px; background: var(--el-fill-color-light, #f0f2f5); display: flex; align-items: center; justify-content: center; flex-shrink: 0; transition: all 0.25s ease; }
.ai-setting-content { flex: 1; padding: 0; }

.ai-setting-panel-header { display: flex; align-items: center; justify-content: space-between; padding: 18px 20px 12px; h3 { margin: 0; font-size: 16px; font-weight: 600; color: var(--el-text-color-primary); } }
.ai-mcp-header-actions { display: flex; align-items: center; gap: 8px; }
.ai-setting-footer { display: flex; align-items: center; justify-content: space-between; width: 100%; }
.ai-setting-footer-right { display: flex; align-items: center; gap: 8px; }

.ai-fade-slide-enter-active, .ai-fade-slide-leave-active { transition: all 0.2s ease; }
.ai-fade-slide-enter-from { opacity: 0; transform: translateX(8px); }
.ai-fade-slide-leave-to { opacity: 0; transform: translateX(-8px); }

.ai-mcp-empty-state { display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 60px 20px; color: var(--el-text-color-placeholder, #a8abb2);
  p { margin: 12px 0 4px; font-size: 14px; font-weight: 500; }
  span { font-size: 12px; }
}
.ai-mcp-empty-hint { margin-top: 8px !important; font-style: italic; opacity: 0.7; }
.ai-form-tip { font-size: 11px; color: var(--el-text-color-placeholder, #a8abb2); line-height: 1.5; margin-top: 4px; }
.ai-form-option-tip { font-size: 12px; color: var(--el-text-color-placeholder, #a8abb2); }
.ai-token-presets { display: flex; gap: 6px; margin-top: 6px; }
.ai-token-preset { font-size: 11px; padding: 2px 8px; border: 1px solid var(--el-border-color-lighter, #ebeef5); border-radius: 4px; cursor: pointer; color: var(--el-text-color-secondary); transition: all 0.2s;
  &:hover { border-color: var(--el-color-primary, #409eff); color: var(--el-color-primary, #409eff); }
  &.is-active { background: var(--el-color-primary, #409eff); color: #fff; border-color: var(--el-color-primary, #409eff); }
}
.ai-slider-row { display: flex; align-items: center; gap: 12px; width: 100%; }
.ai-slider-label { font-size: 12px; color: var(--el-text-color-secondary, #909399); white-space: nowrap; }
.ai-slider-value { font-size: 13px; font-weight: 600; color: var(--el-color-primary, #409eff); min-width: 28px; text-align: center; }
.ai-llm-status { display: inline-flex; align-items: center; gap: 6px; font-size: 12px; padding: 4px 12px; border-radius: 20px; font-weight: 500;
  &.is-green { background: var(--el-color-success-light-9, #f0f9eb); color: var(--el-color-success, #67c23a); }
  &.is-red { background: var(--el-color-danger-light-9, #fef0f0); color: var(--el-color-danger, #f56c6c); }
  &.is-yellow { background: var(--el-color-warning-light-9, #fdf6ec); color: var(--el-color-warning, #e6a23c); }
}
.ai-test-result { display: flex; align-items: center; gap: 6px; margin: 0 20px 16px; padding: 8px 12px; border-radius: 8px; font-size: 13px;
  &.is-success { background: var(--el-color-success-light-9, #f0f9eb); color: var(--el-color-success, #67c23a); }
  &.is-error { background: var(--el-color-danger-light-9, #fef0f0); color: var(--el-color-danger, #f56c6c); }
}
.ai-setting-form { padding: 0 20px; }

// ===== MCP =====
.ai-mcp-status-bar { display: flex; align-items: center; gap: 16px; padding: 0 20px 12px; flex-wrap: wrap; }
.ai-mcp-status-item { display: flex; align-items: center; gap: 6px; font-size: 12px; color: var(--el-text-color-secondary, #909399); }
.ai-mcp-status-dot { width: 8px; height: 8px; border-radius: 50%; display: inline-block;
  &.is-green { background: var(--el-color-success, #67c23a); }
  &.is-gray { background: var(--el-text-color-placeholder, #a8abb2); }
}
.ai-mcp-list { display: flex; flex-direction: column; gap: 8px; padding: 0 20px 16px; }
.ai-mcp-card { display: flex; align-items: center; justify-content: space-between; padding: 12px 14px 12px 0; border: 1px solid var(--el-border-color-lighter, #ebeef5); border-radius: 10px; transition: all 0.25s ease; position: relative; overflow: hidden; flex-wrap: wrap;
  &:hover { border-color: var(--el-border-color, #dcdfe6); box-shadow: 0 2px 8px rgba(0,0,0,0.06); transform: translateY(-1px); }
}
.ai-mcp-card-indicator { width: 3px; align-self: stretch; flex-shrink: 0; background: var(--el-fill-color-light, #e4e7ed); border-radius: 0 2px 2px 0; margin-right: 14px; transition: background 0.25s;
  .ai-mcp-card.is-enabled & { background: var(--el-color-success, #67c23a); }
}
.ai-mcp-card-left { display: flex; align-items: center; gap: 12px; flex: 1; min-width: 0; }
.ai-mcp-card-icon { width: 36px; height: 36px; border-radius: 8px; background: var(--el-fill-color-light, #f5f7fa); display: flex; align-items: center; justify-content: center; color: var(--el-color-primary, #409eff); flex-shrink: 0; transition: all 0.25s;
  &.is-off { color: var(--el-text-color-placeholder, #a8abb2); }
}
.ai-mcp-card-info { flex: 1; min-width: 0; }
.ai-mcp-card-name { font-size: 14px; font-weight: 600; color: var(--el-text-color-primary); display: flex; align-items: center; gap: 6px; flex-wrap: wrap; }
.ai-mcp-card-url { font-size: 12px; color: var(--el-text-color-secondary, #909399); margin-top: 2px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;
  code { font-size: 11px; background: var(--el-fill-color, #e4e7ed); padding: 1px 6px; border-radius: 3px; }
}
.ai-mcp-card-desc { font-size: 12px; color: var(--el-text-color-secondary, #909399); margin-top: 4px; }
.ai-mcp-card-conn { display: flex; align-items: center; gap: 6px; margin-top: 4px; flex-wrap: wrap; }
.ai-mcp-conn-dot { width: 6px; height: 6px; border-radius: 50%; display: inline-block; &.is-green { background: var(--el-color-success, #67c23a); } &.is-amber { background: #e6a23c; } &.is-gray { background: var(--el-text-color-placeholder, #a8abb2); } }
.ai-mcp-conn-text { font-size: 11px; color: var(--el-text-color-secondary, #909399); }
.ai-mcp-conn-error { font-size: 11px; color: var(--el-color-danger, #f56c6c); }
.ai-mcp-card-actions { display: flex; align-items: center; gap: 8px; flex-shrink: 0; margin-left: 8px; }
.ai-mcp-card-delete { cursor: pointer; color: var(--el-text-color-placeholder, #a8abb2); padding: 4px; border-radius: 4px; display: flex; align-items: center; transition: all 0.2s;
  &:hover { color: var(--el-color-danger, #f56c6c); background: var(--el-color-danger-light-9, #fef0f0); }
}
.ai-mcp-security-tip { display: flex; align-items: center; gap: 6px; padding: 0 20px 16px; font-size: 12px; color: var(--el-color-warning, #e6a23c); }
.ai-mcp-badge { font-size: 11px; padding: 1px 6px; border-radius: 4px; font-weight: 500;
  &.is-enabled { background: var(--el-color-success-light-9, #f0f9eb); color: var(--el-color-success, #67c23a); }
  &.is-disabled { background: var(--el-fill-color, #e4e7ed); color: var(--el-text-color-placeholder, #a8abb2); }
  &.is-builtin { background: #e8f4fd; color: #409eff; }
}

// ===== MCP Add Dialog =====
.ai-mcp-add-form { padding: 8px 0; }
.ai-auth-type-group { display: flex; gap: 8px; }
.ai-auth-type-btn { padding: 6px 16px; border: 1px solid var(--el-border-color, #dcdfe6); border-radius: 6px; cursor: pointer; font-size: 13px; color: var(--el-text-color-regular); transition: all 0.2s; user-select: none;
  &:hover { border-color: var(--el-color-primary, #409eff); color: var(--el-color-primary, #409eff); }
  &.is-active { background: var(--el-color-primary, #409eff); color: #fff; border-color: var(--el-color-primary, #409eff); }
}
.ai-mcp-json-hint { font-size: 12px; color: var(--el-text-color-secondary, #909399); margin-bottom: 8px; line-height: 1.6; }
.ai-mcp-json-error { font-size: 12px; color: var(--el-color-danger, #f56c6c); margin-top: 8px; }

// ===== Agent =====
.ai-agent-config-list { padding: 0 20px 16px; display: flex; flex-direction: column; gap: 12px; }
.ai-agent-config-card { border: 1px solid var(--el-border-color-lighter, #ebeef5); border-radius: 10px; overflow: hidden; }
.ai-agent-config-header { display: flex; align-items: center; justify-content: space-between; padding: 12px 14px; background: var(--el-fill-color-light, #f5f7fa); }
.ai-agent-config-name { display: flex; align-items: center; gap: 8px; span:first-child { font-size: 14px; font-weight: 600; } }
.ai-agent-config-type { font-size: 11px; padding: 1px 6px; background: #e8f4fd; color: #409eff; border-radius: 4px; font-weight: 500; }
.ai-agent-config-body { padding: 12px 14px; }
.ai-agent-kb-bindings { border-top: 1px solid var(--el-border-color-lighter, #ebeef5); padding: 10px 14px 12px; }
.ai-agent-kb-title { font-size: 13px; font-weight: 600; color: var(--el-text-color-primary, #303133); margin-bottom: 2px; }
.ai-agent-kb-hint { font-size: 11px; color: var(--el-text-color-placeholder, #a8abb2); margin-bottom: 8px; }
.ai-agent-kb-checks { display: flex; flex-wrap: wrap; gap: 6px 12px; }

// ===== Skill =====
.ai-skill-list { display: flex; flex-direction: column; gap: 8px; padding: 0 20px 16px; }
.ai-skill-card { display: flex; align-items: center; justify-content: space-between; padding: 12px 14px; border: 1px solid var(--el-border-color-lighter, #ebeef5); border-radius: 10px; transition: all 0.25s; }
.ai-skill-card-left { display: flex; align-items: center; gap: 12px; flex: 1; min-width: 0; }
.ai-skill-card-icon { width: 36px; height: 36px; border-radius: 8px; background: var(--el-fill-color-light, #f5f7fa); display: flex; align-items: center; justify-content: center; color: var(--el-color-primary, #409eff); flex-shrink: 0;
  &.is-off { color: var(--el-text-color-placeholder, #a8abb2); }
}
.ai-skill-card-info { flex: 1; min-width: 0; }
.ai-skill-card-name { font-size: 14px; font-weight: 600; display: flex; align-items: center; gap: 6px; flex-wrap: wrap; }
.ai-skill-version { font-size: 11px; color: var(--el-text-color-placeholder, #a8abb2); }
.ai-skill-card-desc { font-size: 12px; color: var(--el-text-color-secondary, #909399); margin-top: 4px; }
.ai-skill-card-actions { display: flex; align-items: center; gap: 8px; flex-shrink: 0; margin-left: 8px; }

// ===== Knowledge =====
.ai-kb-doc-list { width: 100%; padding: 8px 14px 4px 30px; border-top: 1px solid var(--el-border-color-lighter, #ebeef5); margin-top: 10px; }
.ai-kb-doc-loading, .ai-kb-doc-empty { font-size: 12px; color: var(--el-text-color-placeholder, #a8abb2); padding: 16px 0; text-align: center; display: flex; align-items: center; justify-content: center; gap: 6px; }
.ai-kb-doc-items { max-height: 340px; overflow: auto; }
.ai-kb-doc-header { display: grid; grid-template-columns: minmax(140px,1fr) 52px 56px 60px 100px 52px; gap: 4px; padding: 6px 10px; font-size: 11px; font-weight: 600; color: var(--el-text-color-placeholder, #a8abb2); border-bottom: 1px solid var(--el-border-color-lighter, #ebeef5); margin-bottom: 4px; min-width: 580px; }
.ai-kb-doc-item { display: grid; grid-template-columns: minmax(140px,1fr) 52px 56px 60px 100px 52px; gap: 4px; align-items: center; padding: 7px 10px; border-radius: 6px; background: var(--el-fill-color-light, #f5f7fa); transition: background 0.2s; font-size: 12px; min-width: 580px; &:hover { background: var(--el-fill-color, #e4e7ed); } }
.ai-kb-doc-item-name { text-align: left; display: flex; align-items: center; gap: 6px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; color: var(--el-text-color-primary, #303133); font-weight: 500; }
.ai-kb-doc-type-icon { flex-shrink: 0; color: var(--el-text-color-secondary, #909399); &.is-url { color: #409eff; } &.is-text { color: #67c23a; } &.is-file { color: #e6a23c; } }
.ai-kb-doc-tag { font-size: 11px; padding: 1px 6px; border-radius: 4px; background: var(--el-fill-color, #e4e7ed); color: var(--el-text-color-secondary, #909399); white-space: nowrap;
  &.is-url { background: #e8f4fd; color: #409eff; } &.is-text { background: #f0f9eb; color: #67c23a; } &.is-file { background: #fdf6ec; color: #e6a23c; }
  &.is-status-pending { background: #fdf6ec; color: #e6a23c; } 
  &.is-status-processing { background: #e8f4fd; color: #409eff; }
  &.is-status-completed { background: #f0f9eb; color: #67c23a; } &.is-status-failed { background: #fef0f0; color: #f56c6c; }
}
.ai-kb-doc-item-source, .ai-kb-doc-item-status { text-align: center; }
.ai-kb-doc-item-size { text-align: center; color: var(--el-text-color-secondary, #909399); font-size: 11px; }
.ai-kb-doc-item-time { text-align: center; color: var(--el-text-color-placeholder, #a8abb2); font-size: 11px; }
.ai-kb-doc-item-action { text-align: center; display: flex; align-items: center; justify-content: center; gap: 2px; }
.ai-kb-model-info { display: flex; align-items: center; gap: 6px; padding: 6px 14px 4px 30px; font-size: 12px; color: var(--el-text-color-secondary, #909399); }
.ai-kb-model-dims { color: var(--el-text-color-placeholder, #a8abb2); font-size: 11px; }
.ai-kb-agent-tags { display: flex; flex-wrap: wrap; gap: 4px; margin-top: 4px; width: 100%; }
.ai-kb-agent-tag { font-size: 11px; padding: 1px 6px; background: #e8f4fd; color: #409eff; border-radius: 4px; }

/* ===== 知识库左右分栏 ===== */
.ai-kb-split { display: flex; gap: 12px; padding: 0 20px 16px; min-height: 260px; }
.ai-kb-list-panel { width: 150px; flex-shrink: 0; border: 1px solid var(--el-border-color-lighter, #ebeef5); border-radius: 8px; display: flex; flex-direction: column; overflow: hidden; }
.ai-kb-list-title { font-size: 12px; font-weight: 600; color: var(--el-text-color-placeholder, #a8abb2); padding: 10px 12px; border-bottom: 1px solid var(--el-border-color-lighter, #ebeef5); display: flex; align-items: center; justify-content: space-between; gap: 8px; }
.ai-kb-list-add-btn { display: inline-flex; align-items: center; justify-content: center; width: 22px; height: 22px; border-radius: 4px; cursor: pointer; color: var(--el-text-color-placeholder, #a8abb2); transition: all 0.2s;
  &:hover { color: var(--el-color-primary, #409eff); background: var(--el-color-primary-light-9, #ecf5ff); }
}
.ai-kb-list-empty { font-size: 12px; color: var(--el-text-color-placeholder, #a8abb2); padding: 20px; text-align: center; }
.ai-kb-list-items { flex: 1; overflow-y: auto; display: flex; flex-direction: column; gap: 2px; padding: 4px; }
.ai-kb-list-item { display: flex; align-items: center; gap: 6px; padding: 8px 10px; border-radius: 6px; cursor: pointer; transition: all 0.2s; position: relative;
  &:hover { background: var(--el-fill-color-light, #f5f7fa); }
  &.is-active { background: var(--el-color-primary-light-9, #ecf5ff); }
}
.ai-kb-list-item-name { display: flex; align-items: center; gap: 6px; font-size: 13px; font-weight: 500; color: var(--el-text-color-primary, #303133); flex: 1; min-width: 0; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.ai-kb-list-item-meta { font-size: 10px; color: var(--el-text-color-placeholder, #a8abb2); white-space: nowrap; }
.ai-kb-list-item-edit,
.ai-kb-list-item-del { flex-shrink: 0; color: var(--el-text-color-placeholder, #a8abb2); padding: 2px; border-radius: 4px; display: flex; opacity: 0; transition: all 0.2s;
  .ai-kb-list-item:hover & { opacity: 1; }
}
.ai-kb-list-item-edit:hover { color: var(--el-color-primary, #409eff); background: var(--el-color-primary-light-9, #ecf5ff); }
.ai-kb-list-item-del:hover { color: var(--el-color-danger, #f56c6c); background: var(--el-color-danger-light-9, #fef0f0); }
.ai-kb-detail-panel { flex: 1; min-width: 0; }
.ai-kb-detail-empty { display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 60px 20px; color: var(--el-text-color-placeholder, #a8abb2); gap: 8px; font-size: 13px; }
.ai-kb-detail-header { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; margin-bottom: 12px; }
.ai-kb-detail-title { font-size: 15px; font-weight: 600; color: var(--el-text-color-primary, #303133); }
.ai-kb-detail-actions { margin-left: auto; }
.ai-kb-detail-desc { font-size: 12px; color: var(--el-text-color-secondary, #909399); margin-top: 2px; width: 100%; }
.ai-kb-doc-section { border: 1px solid var(--el-border-color-lighter, #ebeef5); border-radius: 8px; overflow: hidden; }
.ai-kb-doc-section-title { font-size: 12px; font-weight: 600; color: var(--el-text-color-placeholder, #a8abb2); padding: 8px 12px; border-bottom: 1px solid var(--el-border-color-lighter, #ebeef5); display: flex; align-items: center; gap: 6px; }
.ai-kb-doc-count { font-weight: 400; font-size: 11px; }
.ai-kb-doc-list { width: 100%; }
.ai-kb-doc-loading, .ai-kb-doc-empty { font-size: 12px; color: var(--el-text-color-placeholder, #a8abb2); padding: 16px 0; text-align: center; display: flex; align-items: center; justify-content: center; gap: 6px; }
.ai-kb-doc-items { max-height: 340px; overflow: auto; }
.ai-kb-doc-header { display: grid; grid-template-columns: minmax(140px,1fr) 52px 56px 60px 100px 52px; gap: 4px; padding: 6px 10px; font-size: 11px; font-weight: 600; color: var(--el-text-color-placeholder, #a8abb2); background: var(--el-fill-color-light, #f5f7fa); min-width: 580px; }
.ai-kb-doc-item { display: grid; grid-template-columns: minmax(140px,1fr) 52px 56px 60px 100px 52px; gap: 4px; align-items: center; padding: 7px 10px; font-size: 12px; min-width: 580px; transition: background 0.2s; &:hover { background: var(--el-fill-color, #e4e7ed); } }
.ai-kb-doc-item-name { text-align: left; display: flex; align-items: center; gap: 6px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; color: var(--el-text-color-primary, #303133); font-weight: 500; }
.ai-kb-doc-type-icon { flex-shrink: 0; color: var(--el-text-color-secondary, #909399); &.is-url { color: #409eff; } &.is-text { color: #67c23a; } &.is-file { color: #e6a23c; } }
.ai-kb-doc-tag { font-size: 11px; padding: 1px 6px; border-radius: 4px; background: var(--el-fill-color, #e4e7ed); color: var(--el-text-color-secondary, #909399); white-space: nowrap;
  &.is-url { background: #e8f4fd; color: #409eff; } &.is-text { background: #f0f9eb; color: #67c23a; } &.is-file { background: #fdf6ec; color: #e6a23c; }
  &.is-status-pending { background: #fdf6ec; color: #e6a23c; }
  &.is-status-processing { background: #e8f4fd; color: #409eff; }
  &.is-status-completed { background: #f0f9eb; color: #67c23a; } &.is-status-failed { background: #fef0f0; color: #f56c6c; }
}
.ai-kb-doc-item-source, .ai-kb-doc-item-status { text-align: center; }
.ai-kb-doc-item-size { text-align: center; color: var(--el-text-color-secondary, #909399); font-size: 11px; }
.ai-kb-doc-item-time { text-align: center; color: var(--el-text-color-placeholder, #a8abb2); font-size: 11px; }
.ai-kb-doc-item-action { text-align: center; display: flex; align-items: center; justify-content: center; gap: 2px; }
.ai-kb-model-info { display: flex; align-items: center; gap: 6px; margin-top: 8px; font-size: 12px; color: var(--el-text-color-secondary, #909399); }
.ai-kb-model-dims { color: var(--el-text-color-placeholder, #a8abb2); font-size: 11px; }
</style>
