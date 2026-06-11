<template>
  <y-dialog
    v-model="visible"
    title="AI 助手设置"
    width="800px"
    append-to-body
  >
    <div class="ai-setting-layout">
      <!-- 左侧菜单 -->
      <div class="ai-setting-menu">
        <div
          v-for="tab in settingTabs"
          :key="tab.name"
          class="ai-setting-menu-item"
          :class="{ 'is-active': activeTab === tab.name }"
          @click="activeTab = tab.name"
        >
          <span class="ai-setting-menu-icon">
            <el-icon :size="16"><component :is="tab.icon" /></el-icon>
          </span>
          <span>{{ tab.label }}</span>
        </div>
      </div>
      <!-- 右侧内容 -->
      <div class="ai-setting-content">
        <!-- LLM 配置 -->
        <transition name="ai-fade-slide" mode="out-in">
          <div v-if="activeTab === 'model'" class="ai-setting-panel">
            <div class="ai-setting-panel-header">
              <h3>模型配置</h3>
              <div
                class="ai-llm-status"
                :class="{
                  'is-green': connectionStatus === 'green',
                  'is-red': connectionStatus === 'red',
                  'is-yellow': connectionStatus === 'yellow',
                }"
              >
                <el-icon :size="14">
                  <CircleCheck v-if="connectionStatus === 'green'" />
                  <CircleClose v-else-if="connectionStatus === 'red'" />
                  <Warning v-else />
                </el-icon>
                <span>{{
                  connectionStatus === "green"
                    ? "LLM 已连接"
                    : connectionStatus === "red"
                    ? "LLM 连接失败"
                    : "LLM 未配置"
                }}</span>
              </div>
            </div>
            <el-form
              :model="settings"
              label-width="90px"
              label-position="left"
              class="ai-setting-form"
            >
              <el-form-item label="API 地址">
                <el-input v-model="settings.apiUrl" placeholder="https://api.openai.com/v1">
                  <template #prefix><el-icon :size="14"><Connection /></el-icon></template>
                </el-input>
                <div class="ai-form-tip">兼容 OpenAI API 格式的服务地址，如 DeepSeek、Ollama 等</div>
              </el-form-item>
              <el-form-item label="API Key">
                <el-input v-model="settings.apiKey" type="password" show-password placeholder="sk-...">
                  <template #prefix><el-icon :size="14"><Lock /></el-icon></template>
                </el-input>
                <div class="ai-form-tip">本地部署的 Ollama 无需填写 API Key</div>
              </el-form-item>
              <el-form-item label="模型名称">
                <el-input v-model="settings.model" placeholder="请输入模型名称" />
              </el-form-item>
              <el-form-item label="最大 Token">
                <el-input-number
                  v-model="settings.maxTokens"
                  :min="256"
                  :max="32768"
                  :step="256"
                  controls-position="right"
                  style="width: 100%"
                />
                <div class="ai-token-presets">
                  <span
                    v-for="t in tokenPresets"
                    :key="t"
                    class="ai-token-preset"
                    :class="{ 'is-active': settings.maxTokens === t }"
                    @click="settings.maxTokens = t"
                  >{{ t }}</span>
                </div>
              </el-form-item>
              <el-form-item label="温度">
                <div class="ai-slider-row">
                  <span class="ai-slider-label">精确</span>
                  <el-slider v-model="settings.temperature" :min="0" :max="2" :step="0.1" style="flex: 1" />
                  <span class="ai-slider-label">创意</span>
                  <span class="ai-slider-value">{{ settings.temperature }}</span>
                </div>
              </el-form-item>
            </el-form>
            <div v-if="testResult" class="ai-test-result" :class="testResult.success ? 'is-success' : 'is-error'">
              <el-icon :size="14">
                <CircleCheck v-if="testResult.success" />
                <CircleClose v-else />
              </el-icon>
              <span>{{ testResult.success ? "连接成功" : `连接失败: ${testResult.error}` }}</span>
            </div>
          </div>
        </transition>

        <!-- MCP 配置 -->
        <transition name="ai-fade-slide" mode="out-in">
          <div v-if="activeTab === 'mcp'" class="ai-setting-panel">
            <div class="ai-setting-panel-header">
              <h3>MCP 服务器</h3>
              <div class="ai-mcp-header-actions">
                <el-button size="small" @click="loadMCPStatus" :loading="mcpStatusLoading">
                  <el-icon :size="12" style="margin-right: 4px"><Refresh /></el-icon>刷新状态
                </el-button>
                <el-dropdown trigger="click" @command="handleMCPAddCommand">
                  <el-button type="primary" size="small">
                    <el-icon :size="12" style="margin-right: 4px"><Plus /></el-icon>添加
                  </el-button>
                  <template #dropdown>
                    <el-dropdown-menu>
                      <el-dropdown-item command="manual">手动添加</el-dropdown-item>
                      <el-dropdown-item command="json">JSON 导入</el-dropdown-item>
                      <el-dropdown-item command="preset">预设添加</el-dropdown-item>
                    </el-dropdown-menu>
                  </template>
                </el-dropdown>
              </div>
            </div>

            <!-- MCP 状态概览 -->
            <div v-if="mcpStatus" class="ai-mcp-status-bar">
              <span class="ai-mcp-status-item">
                <span class="ai-mcp-status-dot is-green"></span>
                已连接 {{ mcpStatus.connected_count }}
              </span>
              <span class="ai-mcp-status-item">
                <span class="ai-mcp-status-dot is-gray"></span>
                总计 {{ mcpStatus.total_count }}
              </span>
              <span class="ai-mcp-status-item">
                工具数 {{ mcpStatus.total_tools }}
              </span>
            </div>

            <!-- 空状态 -->
            <div v-if="mcpConfigs.length === 0" class="ai-mcp-empty-state">
              <div class="ai-mcp-empty-icon"><el-icon :size="40"><Connection /></el-icon></div>
              <p>暂无 MCP 服务器配置</p>
              <span>添加 MCP 服务器可扩展 AI 助手的工具能力</span>
              <span class="ai-mcp-empty-hint">点击右下角添加按钮开始配置</span>
            </div>

            <!-- MCP 列表 -->
            <div v-else class="ai-mcp-list">
              <div v-for="config in mcpConfigs" :key="config.id" class="ai-mcp-card" :class="{ 'is-enabled': config.enabled }">
                <div class="ai-mcp-card-indicator"></div>
                <div class="ai-mcp-card-left">
                  <div class="ai-mcp-card-icon" :class="{ 'is-off': !config.enabled }">
                    <el-icon :size="18">
                      <Monitor v-if="config.transport_type === 'stdio'" />
                      <Connection v-else />
                    </el-icon>
                  </div>
                  <div class="ai-mcp-card-info">
                    <div class="ai-mcp-card-name">
                      {{ config.name }}
                      <span v-if="config.source === 'builtin'" class="ai-mcp-badge is-builtin">内置</span>
                      <span v-else-if="config.enabled" class="ai-mcp-badge is-enabled">已启用</span>
                      <span v-else class="ai-mcp-badge is-disabled">已禁用</span>
                    </div>
                    <div class="ai-mcp-card-url">
                      <template v-if="config.transport_type === 'stdio'">
                        <code>{{ config.command }} {{ (config.args || []).join(' ') }}</code>
                      </template>
                      <template v-else>{{ config.server_url }}</template>
                    </div>
                    <div v-if="config.description" class="ai-mcp-card-desc">{{ config.description }}</div>
                    <!-- 连接状态 -->
                    <div v-if="getMCPServerStatus(config.name)" class="ai-mcp-card-conn">
                      <span
                        class="ai-mcp-conn-dot"
                        :class="{
                          'is-green': getMCPServerStatus(config.name)?.connected,
                          'is-amber': getMCPServerStatus(config.name)?.enabled && !getMCPServerStatus(config.name)?.connected,
                          'is-gray': !getMCPServerStatus(config.name)?.enabled,
                        }"
                      ></span>
                      <span class="ai-mcp-conn-text">
                        {{ getMCPServerStatus(config.name)?.connected ? `已连接 (${getMCPServerStatus(config.name)?.tool_count} 工具)` :
                           getMCPServerStatus(config.name)?.enabled ? '连接异常' : '已禁用' }}
                      </span>
                      <span v-if="getMCPServerStatus(config.name)?.error" class="ai-mcp-conn-error">
                        {{ getMCPServerStatus(config.name).error }}
                      </span>
                    </div>
                  </div>
                </div>
                <div class="ai-mcp-card-actions">
                  <el-switch v-model="config.enabled" size="small" @change="handleToggleMCP(config)" />
                  <span class="ai-mcp-card-delete" @click="handleDeleteMCP(config)">
                    <el-icon :size="14"><Delete /></el-icon>
                  </span>
                </div>
              </div>
            </div>

            <div class="ai-mcp-security-tip">
              <el-icon :size="14"><Warning /></el-icon>
              <span>配置 MCP 服务器前请确认来源，甄别安全风险</span>
            </div>
          </div>
        </transition>

        <!-- 智能体配置 -->
        <transition name="ai-fade-slide" mode="out-in">
          <div v-if="activeTab === 'agents'" class="ai-setting-panel">
            <div class="ai-setting-panel-header">
              <h3>智能体配置</h3>
            </div>
            <div class="ai-agent-config-list">
              <div v-for="agent in agentConfigs" :key="agent.id" class="ai-agent-config-card">
                <div class="ai-agent-config-header">
                  <div class="ai-agent-config-name">
                    <span>{{ agent.name }}</span>
                    <span class="ai-agent-config-type">{{ agent.agent_type }}</span>
                  </div>
                  <el-switch v-model="agent.enabled" size="small" @change="handleUpdateAgentConfig(agent)" />
                </div>
                <div class="ai-agent-config-body">
                  <el-form label-width="100px" label-position="left" size="small">
                    <el-form-item label="描述">
                      <el-input v-model="agent.description" @change="handleUpdateAgentConfig(agent)" />
                    </el-form-item>
                    <el-form-item label="最大对话轮次">
                      <el-input-number v-model="agent.max_rounds" :min="1" :max="100" controls-position="right" @change="handleUpdateAgentConfig(agent)" />
                    </el-form-item>
                    <el-form-item label="最大迭代次数">
                      <el-input-number v-model="agent.max_iterations" :min="1" :max="50" controls-position="right" @change="handleUpdateAgentConfig(agent)" />
                    </el-form-item>
                  </el-form>
                </div>
              </div>
              <div v-if="agentConfigs.length === 0" class="ai-mcp-empty-state">
                <div class="ai-mcp-empty-icon"><el-icon :size="40"><Monitor /></el-icon></div>
                <p>暂无智能体配置</p>
              </div>
            </div>
          </div>
        </transition>

        <!-- 技能管理 -->
        <transition name="ai-fade-slide" mode="out-in">
          <div v-if="activeTab === 'skills'" class="ai-setting-panel">
            <div class="ai-setting-panel-header">
              <h3>技能管理</h3>
              <el-button type="primary" size="small" @click="showSkillAddDialog">
                <el-icon :size="12" style="margin-right: 4px"><Plus /></el-icon>添加技能
              </el-button>
            </div>
            <div v-if="skillConfigs.length === 0" class="ai-mcp-empty-state">
              <div class="ai-mcp-empty-icon"><el-icon :size="40"><MagicStick /></el-icon></div>
              <p>暂无技能配置</p>
              <span>技能可以让 AI 助手获得特定领域的专业能力</span>
            </div>
            <div v-else class="ai-skill-list">
              <div v-for="skill in skillConfigs" :key="skill.id" class="ai-skill-card" :class="{ 'is-enabled': skill.enabled }">
                <div class="ai-skill-card-left">
                  <div class="ai-skill-card-icon" :class="{ 'is-off': !skill.enabled }">
                    <el-icon :size="18"><MagicStick /></el-icon>
                  </div>
                  <div class="ai-skill-card-info">
                    <div class="ai-skill-card-name">
                      {{ skill.name }}
                      <span v-if="skill.is_builtin" class="ai-mcp-badge is-builtin">内置</span>
                      <span v-else-if="skill.enabled" class="ai-mcp-badge is-enabled">已启用</span>
                      <span v-else class="ai-mcp-badge is-disabled">已禁用</span>
                      <span v-if="skill.version" class="ai-skill-version">v{{ skill.version }}</span>
                    </div>
                    <div class="ai-skill-card-desc">{{ skill.description }}</div>
                  </div>
                </div>
                <div class="ai-skill-card-actions">
                  <el-switch v-model="skill.enabled" size="small" @change="handleToggleSkill(skill)" />
                  <span class="ai-mcp-card-delete" @click="handleEditSkill(skill)">
                    <el-icon :size="14"><Edit /></el-icon>
                  </span>
                  <span v-if="!skill.is_builtin" class="ai-mcp-card-delete" @click="handleDeleteSkill(skill)">
                    <el-icon :size="14"><Delete /></el-icon>
                  </span>
                </div>
              </div>
            </div>
          </div>
        </transition>

        <!-- 知识库 -->
        <transition name="ai-fade-slide" mode="out-in">
          <div v-if="activeTab === 'knowledge'" class="ai-setting-panel">
            <div class="ai-setting-panel-header">
              <h3>知识库</h3>
              <div class="ai-mcp-header-actions">
                <el-button size="small" :loading="kbIngestLoading" @click="handleIngestApiDocs()">
                  <el-icon :size="12" style="margin-right: 4px"><Connection /></el-icon>导入 API 文档
                </el-button>
                <el-dropdown trigger="click" @command="(cmd) => cmd === 'add' ? (kbAddVisible = true) : cmd === 'url' ? (kbUrlVisible = true) : (kbTextVisible = true)">
                  <el-button type="primary" size="small">
                    <el-icon :size="12" style="margin-right: 4px"><Plus /></el-icon>添加
                  </el-button>
                  <template #dropdown>
                    <el-dropdown-menu>
                      <el-dropdown-item command="add">新建知识库</el-dropdown-item>
                      <el-dropdown-item command="url">从 URL 添加</el-dropdown-item>
                      <el-dropdown-item command="text">从文本添加</el-dropdown-item>
                    </el-dropdown-menu>
                  </template>
                </el-dropdown>
              </div>
            </div>

            <!-- 空状态 -->
            <div v-if="knowledgeBases.length === 0" class="ai-mcp-empty-state">
              <div class="ai-mcp-empty-icon"><el-icon :size="40"><Collection /></el-icon></div>
              <p>暂无知识库</p>
              <span>知识库可以让 AI 助手检索外部知识，减少幻觉</span>
              <span class="ai-mcp-empty-hint">点击"导入 API 文档"一键创建并导入系统 API 文档</span>
            </div>

            <!-- 知识库列表 -->
            <div v-else class="ai-mcp-list">
              <div v-for="kb in knowledgeBases" :key="kb.id" class="ai-mcp-card is-enabled">
                <div class="ai-mcp-card-indicator"></div>
                <div class="ai-mcp-card-left">
                  <div class="ai-mcp-card-icon">
                    <el-icon :size="18"><Collection /></el-icon>
                  </div>
                  <div class="ai-mcp-card-info">
                    <div class="ai-mcp-card-name">
                      {{ kb.name }}
                      <span class="ai-mcp-badge is-enabled">{{ kb.doc_count || 0 }} 文档</span>
                      <span class="ai-mcp-badge is-builtin">{{ kb.vector_count || 0 }} 向量</span>
                    </div>
                    <div v-if="kb.description" class="ai-mcp-card-desc">{{ kb.description }}</div>
                    <div class="ai-mcp-card-desc">
                      嵌入模型: {{ kb.embedding_model || '未配置' }}
                    </div>
                    <!-- 智能体绑定标签 -->
                    <div v-if="getKbAgentNames(kb.id).length" class="ai-kb-agent-tags">
                      <span v-for="name in getKbAgentNames(kb.id)" :key="name" class="ai-kb-agent-tag">{{ name }}</span>
                    </div>
                  </div>
                </div>
                <div class="ai-mcp-card-actions">
                  <el-dropdown trigger="click" @command="(cmd) => cmd === 'bind' ? null : cmd === 'ingest' ? handleIngestApiDocs(kb.id) : null">
                    <span class="ai-mcp-card-delete" style="color: var(--el-color-primary)">
                      <el-icon :size="14"><Edit /></el-icon>
                    </span>
                    <template #dropdown>
                      <el-dropdown-menu>
                        <el-dropdown-item command="ingest" :disabled="kbIngestLoading">导入 API 文档到此知识库</el-dropdown-item>
                      </el-dropdown-menu>
                    </template>
                  </el-dropdown>
                  <span class="ai-mcp-card-delete" @click="handleDeleteKnowledgeBase(kb)">
                    <el-icon :size="14"><Delete /></el-icon>
                  </span>
                </div>
              </div>
            </div>

            <!-- 智能体绑定区域 -->
            <div v-if="knowledgeBases.length > 0 && agentConfigs.length > 0" class="ai-kb-binding-section">
              <div class="ai-kb-binding-title">智能体绑定</div>
              <div class="ai-kb-binding-hint">选择哪些智能体可以使用对应知识库</div>
              <div class="ai-kb-binding-grid">
                <div v-for="agent in agentConfigs" :key="agent.id" class="ai-kb-binding-row">
                  <span class="ai-kb-binding-agent">{{ agent.name }}</span>
                  <div class="ai-kb-binding-checks">
                    <el-checkbox
                      v-for="kb in knowledgeBases"
                      :key="kb.id"
                      :model-value="!!agentBindings.find(b => String(b.knowledge_base) === String(kb.id) && String(b.agent_config) === String(agent.id))"
                      @change="handleToggleKbAgent(kb.id, agent.id)"
                      size="small"
                    >{{ kb.name }}</el-checkbox>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </transition>
      </div>
    </div>
    <template #footer>
      <div class="ai-setting-footer">
        <el-button v-if="activeTab === 'model'" :loading="testing" :disabled="!settings.apiUrl" @click="$emit('test-connection')">
          <el-icon v-if="!testing" :size="14" style="margin-right: 4px"><Connection /></el-icon>
          {{ testing ? "测试中..." : "测试连接" }}
        </el-button>
        <div v-else></div>
        <div class="ai-setting-footer-right">
          <el-button @click="visible = false">取消</el-button>
          <el-button type="primary" @click="handleSave">
            <el-icon :size="14" style="margin-right: 4px"><CircleCheck /></el-icon>保存
          </el-button>
        </div>
      </div>
    </template>
  </y-dialog>

  <!-- MCP 手动添加对话框 -->
  <el-dialog v-model="mcpAddVisible" title="添加 MCP 服务器" width="480px" append-to-body class="ai-mcp-add-dialog">
    <el-form :model="mcpForm" label-width="100px" label-position="left" class="ai-mcp-add-form">
      <el-form-item label="传输类型">
        <div class="ai-auth-type-group">
          <span
            class="ai-auth-type-btn"
            :class="{ 'is-active': mcpForm.transport_type === 'http' }"
            @click="mcpForm.transport_type = 'http'"
          >HTTP</span>
          <span
            class="ai-auth-type-btn"
            :class="{ 'is-active': mcpForm.transport_type === 'stdio' }"
            @click="mcpForm.transport_type = 'stdio'"
          >STDIO</span>
        </div>
      </el-form-item>
      <el-form-item label="名称">
        <el-input v-model="mcpForm.name" placeholder="my-mcp-server" />
      </el-form-item>
      <!-- HTTP 模式 -->
      <template v-if="mcpForm.transport_type === 'http'">
        <el-form-item label="服务器 URL">
          <el-input v-model="mcpForm.server_url" placeholder="http://localhost:3000" />
        </el-form-item>
        <el-form-item label="认证类型">
          <div class="ai-auth-type-group">
            <span
              v-for="opt in authTypeOptions"
              :key="opt.value"
              class="ai-auth-type-btn"
              :class="{ 'is-active': mcpForm.auth_type === opt.value }"
              @click="mcpForm.auth_type = opt.value"
            >{{ opt.label }}</span>
          </div>
        </el-form-item>
        <el-form-item v-if="mcpForm.auth_type !== 'none'" label="认证令牌">
          <el-input v-model="mcpForm.auth_token" type="password" show-password />
        </el-form-item>
      </template>
      <!-- STDIO 模式 -->
      <template v-if="mcpForm.transport_type === 'stdio'">
        <el-form-item label="启动命令">
          <el-input v-model="mcpForm.command" placeholder="npx" />
        </el-form-item>
        <el-form-item label="参数">
          <el-select v-model="mcpForm.args" multiple filterable allow-create default-first-option placeholder="输入参数后回车" style="width: 100%">
          </el-select>
        </el-form-item>
        <el-form-item label="环境变量">
          <el-input v-model="mcpForm.envText" type="textarea" :rows="2" placeholder='{"KEY": "value"}' />
        </el-form-item>
      </template>
      <el-form-item label="描述">
        <el-input v-model="mcpForm.description" placeholder="可选，描述此 MCP 服务器的用途" />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="mcpAddVisible = false">取消</el-button>
      <el-button type="primary" @click="handleAddMCPConfig">添加</el-button>
    </template>
  </el-dialog>

  <!-- MCP JSON 导入对话框 -->
  <el-dialog v-model="mcpJsonVisible" title="JSON 导入" width="520px" append-to-body>
    <div class="ai-mcp-json-hint">请从 MCP Servers 的介绍页面复制配置 JSON（优先使用 NPX 或 UVX 配置），并粘贴到输入框中。</div>
    <el-input v-model="mcpJsonText" type="textarea" :rows="8" placeholder='{"mcpServers": {"server-name": {"command": "npx", "args": [...]}}}' />
    <div v-if="mcpJsonError" class="ai-mcp-json-error">{{ mcpJsonError }}</div>
    <template #footer>
      <el-button @click="mcpJsonVisible = false">取消</el-button>
      <el-button type="primary" @click="handleImportMCPJson" :loading="mcpJsonLoading">导入</el-button>
    </template>
  </el-dialog>

  <!-- MCP 预设添加对话框 -->
  <el-dialog v-model="mcpPresetVisible" title="预设添加" width="480px" append-to-body>
    <div class="ai-mcp-preset-list">
      <div v-for="preset in mcpPresets" :key="preset.name" class="ai-mcp-preset-card" :class="{ 'is-added': preset.added }">
        <div class="ai-mcp-preset-info">
          <div class="ai-mcp-preset-name">{{ preset.name }}</div>
          <div class="ai-mcp-preset-desc">{{ preset.description }}</div>
          <div class="ai-mcp-preset-cmd"><code>{{ preset.command }} {{ (preset.args || []).join(' ') }}</code></div>
        </div>
        <el-button :type="preset.added ? 'info' : 'primary'" size="small" :disabled="preset.added" @click="handleAddMCPPreset(preset)">
          {{ preset.added ? '已添加' : '添加' }}
        </el-button>
      </div>
    </div>
  </el-dialog>

  <!-- Skill 添加/编辑对话框 -->
  <el-dialog v-model="skillEditVisible" :title="skillEditForm.id ? '编辑技能' : '添加技能'" width="560px" append-to-body>
    <el-form :model="skillEditForm" label-width="90px" label-position="left">
      <el-form-item label="名称">
        <el-input v-model="skillEditForm.name" placeholder="skill-name" :disabled="!!skillEditForm.is_builtin" />
      </el-form-item>
      <el-form-item label="描述">
        <el-input v-model="skillEditForm.description" placeholder="简短描述此技能的用途" />
      </el-form-item>
      <el-form-item label="版本号">
        <el-input v-model="skillEditForm.version" placeholder="1.0.0" style="width: 160px" />
      </el-form-item>
      <el-form-item label="排序权重">
        <el-input-number v-model="skillEditForm.order" :min="0" :max="999" controls-position="right" style="width: 160px" />
      </el-form-item>
      <el-form-item label="关联智能体">
        <el-select v-model="skillEditForm.agent_ids" multiple placeholder="选择可使用此技能的智能体" style="width: 100%">
          <el-option v-for="agent in agentConfigs" :key="agent.id" :label="agent.name" :value="agent.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="Skill 指令">
        <el-input v-model="skillEditForm.prompt" type="textarea" :rows="8" placeholder="输入给 AI 的指令内容（支持 Markdown）" />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="skillEditVisible = false">取消</el-button>
      <el-button type="primary" @click="handleSaveSkill">保存</el-button>
    </template>
  </el-dialog>

  <!-- 新建知识库对话框 -->
  <el-dialog v-model="kbAddVisible" title="新建知识库" width="480px" append-to-body>
    <el-form :model="kbAddForm" label-width="90px" label-position="left">
      <el-form-item label="名称">
        <el-input v-model="kbAddForm.name" placeholder="知识库名称" />
      </el-form-item>
      <el-form-item label="描述">
        <el-input v-model="kbAddForm.description" type="textarea" :rows="2" placeholder="可选，描述知识库用途" />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="kbAddVisible = false">取消</el-button>
      <el-button type="primary" @click="handleCreateKnowledgeBase">创建</el-button>
    </template>
  </el-dialog>

  <!-- 从 URL 添加文档对话框 -->
  <el-dialog v-model="kbUrlVisible" title="从 URL 添加文档" width="480px" append-to-body>
    <el-form :model="kbUrlForm" label-width="90px" label-position="left">
      <el-form-item label="目标知识库">
        <el-select v-model="kbUrlForm.knowledge_base_id" placeholder="选择知识库" style="width: 100%">
          <el-option v-for="kb in knowledgeBases" :key="kb.id" :label="kb.name" :value="kb.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="URL">
        <el-input v-model="kbUrlForm.url" placeholder="https://example.com/docs" />
      </el-form-item>
      <el-form-item label="标题">
        <el-input v-model="kbUrlForm.title" placeholder="可选，默认使用 URL" />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="kbUrlVisible = false">取消</el-button>
      <el-button type="primary" @click="handleAddFromUrl">添加</el-button>
    </template>
  </el-dialog>

  <!-- 从文本添加文档对话框 -->
  <el-dialog v-model="kbTextVisible" title="从文本添加文档" width="520px" append-to-body>
    <el-form :model="kbTextForm" label-width="90px" label-position="left">
      <el-form-item label="目标知识库">
        <el-select v-model="kbTextForm.knowledge_base_id" placeholder="选择知识库" style="width: 100%">
          <el-option v-for="kb in knowledgeBases" :key="kb.id" :label="kb.name" :value="kb.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="标题">
        <el-input v-model="kbTextForm.title" placeholder="文档标题" />
      </el-form-item>
      <el-form-item label="内容">
        <el-input v-model="kbTextForm.text" type="textarea" :rows="6" placeholder="输入文档内容" />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="kbTextVisible = false">取消</el-button>
      <el-button type="primary" @click="handleAddFromText">添加</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, reactive, watch, computed } from "vue";
import {
  Setting, Monitor, Connection, Plus, Delete, CircleCheck, CircleClose,
  Warning, Lock, Refresh, Edit, MagicStick, Collection,
} from "@element-plus/icons-vue";
import {
  listMCPConfigs, addMCPConfig, updateMCPConfig, delMCPConfig,
  getMCPStatus, getMCPPresets, addMCPPreset, importMCPJson,
  listSkillConfigs, addSkillConfig, updateSkillConfig, deleteSkillConfig,
} from "@/api/tools/ai";
import {
  listKnowledgeBases, addKnowledgeBase, deleteKnowledgeBase,
  listAgentBindings, addAgentBinding, deleteAgentBinding,
  addFromUrl, addFromText, ingestApiDocs,
} from "@/api/tools/knowledge";
import request from "@/utils/request";

const props = defineProps({
  modelValue: { type: Boolean, default: false },
  settings: { type: Object, required: true },
  connectionStatus: { type: String, default: "yellow" },
  testing: { type: Boolean, default: false },
  testResult: { type: Object, default: null },
});

const emit = defineEmits(["update:modelValue", "save", "test-connection"]);

const visible = computed({
  get: () => props.modelValue,
  set: (val) => emit("update:modelValue", val),
});

const activeTab = ref("model");
const settingTabs = [
  { name: "model", label: "模型配置", icon: "Monitor" },
  { name: "mcp", label: "MCP 服务器", icon: "Connection" },
  { name: "agents", label: "智能体配置", icon: "Setting" },
  { name: "skills", label: "技能管理", icon: "MagicStick" },
  { name: "knowledge", label: "知识库", icon: "Collection" },
];

const tokenPresets = [1024, 2048, 4096, 8192];
const authTypeOptions = [
  { label: "无认证", value: "none" },
  { label: "Bearer", value: "bearer" },
  { label: "API Key", value: "apikey" },
];

// ============ MCP ============
const mcpConfigs = ref([]);
const mcpAddVisible = ref(false);
const mcpStatus = ref(null);
const mcpStatusLoading = ref(false);
const mcpPresets = ref([]);
const mcpJsonVisible = ref(false);
const mcpJsonText = ref("");
const mcpJsonError = ref("");
const mcpJsonLoading = ref(false);
const mcpForm = reactive({
  name: "", transport_type: "http", server_url: "", auth_type: "none", auth_token: "",
  command: "", args: [], envText: "", description: "",
});

// Agent configs
const agentConfigs = ref([]);

// ============ Skill ============
const skillConfigs = ref([]);
const skillEditVisible = ref(false);
const skillEditForm = reactive({
  id: null, name: "", description: "", prompt: "", enabled: true,
  is_builtin: false, version: "1.0.0", order: 0, agent_ids: [],
});

// ============ Knowledge ============
const knowledgeBases = ref([]);
const agentBindings = ref([]);
const kbAddVisible = ref(false);
const kbAddForm = reactive({ name: "", description: "" });
const kbUrlVisible = ref(false);
const kbUrlForm = reactive({ knowledge_base_id: "", url: "", title: "" });
const kbTextVisible = ref(false);
const kbTextForm = reactive({ knowledge_base_id: "", title: "", text: "" });
const kbIngestLoading = ref(false);

async function loadMCPConfigs() {
  try {
    const res = await listMCPConfigs();
    mcpConfigs.value = res.data || [];
  } catch (e) { /* ignore */ }
}

async function loadMCPStatus() {
  mcpStatusLoading.value = true;
  try {
    const res = await getMCPStatus();
    mcpStatus.value = res.data || null;
  } catch (e) { /* ignore */ }
  finally { mcpStatusLoading.value = false; }
}

async function loadMCPPresets() {
  try {
    const res = await getMCPPresets();
    mcpPresets.value = res.data || [];
  } catch (e) { /* ignore */ }
}

async function loadAgentConfigs() {
  try {
    const res = await request({ url: "/tools/ai/agent_configs/", method: "get" });
    agentConfigs.value = res.data || [];
  } catch (e) { /* ignore */ }
}

async function loadSkillConfigs() {
  try {
    const res = await listSkillConfigs();
    skillConfigs.value = res.data || [];
  } catch (e) { /* ignore */ }
}

function getMCPServerStatus(name) {
  if (!mcpStatus.value?.servers) return null;
  return mcpStatus.value.servers.find(s => s.name === name);
}

function handleMCPAddCommand(command) {
  if (command === "manual") {
    mcpForm.name = "";
    mcpForm.transport_type = "http";
    mcpForm.server_url = "";
    mcpForm.auth_type = "none";
    mcpForm.auth_token = "";
    mcpForm.command = "";
    mcpForm.args = [];
    mcpForm.envText = "";
    mcpForm.description = "";
    mcpAddVisible.value = true;
  } else if (command === "json") {
    mcpJsonText = "";
    mcpJsonError.value = "";
    mcpJsonVisible.value = true;
  } else if (command === "preset") {
    loadMCPPresets();
    mcpPresetVisible.value = true;
  }
}

const mcpPresetVisible = ref(false);

async function handleAddMCPConfig() {
  try {
    const data = {
      name: mcpForm.name,
      transport_type: mcpForm.transport_type,
      description: mcpForm.description,
    };
    if (mcpForm.transport_type === "http") {
      data.server_url = mcpForm.server_url;
      data.auth_type = mcpForm.auth_type;
      data.auth_token = mcpForm.auth_token;
    } else {
      data.command = mcpForm.command;
      data.args = mcpForm.args;
      if (mcpForm.envText) {
        try { data.env = JSON.parse(mcpForm.envText); } catch (e) { /* ignore */ }
      }
    }
    await addMCPConfig(data);
    mcpAddVisible.value = false;
    loadMCPConfigs();
    loadMCPStatus();
  } catch (e) { /* ignore */ }
}

async function handleImportMCPJson() {
  mcpJsonError.value = "";
  try {
    const parsed = JSON.parse(mcpJsonText.value);
    if (!parsed.mcpServers || typeof parsed.mcpServers !== "object") {
      mcpJsonError.value = "配置 JSON 必须包含 'mcpServers' 对象";
      return;
    }
    mcpJsonLoading.value = true;
    await importMCPJson(parsed);
    mcpJsonVisible.value = false;
    loadMCPConfigs();
    loadMCPStatus();
  } catch (e) {
    if (e instanceof SyntaxError) {
      mcpJsonError.value = `JSON 格式错误: ${e.message}`;
    } else {
      mcpJsonError.value = `导入失败: ${e.message || "未知错误"}`;
    }
  } finally {
    mcpJsonLoading.value = false;
  }
}

async function handleAddMCPPreset(preset) {
  try {
    await addMCPPreset(preset.name);
    preset.added = true;
    loadMCPConfigs();
    loadMCPStatus();
  } catch (e) { /* ignore */ }
}

async function handleToggleMCP(config) {
  try {
    const data = {
      name: config.name,
      transport_type: config.transport_type,
      server_url: config.server_url,
      auth_type: config.auth_type,
      enabled: config.enabled,
      command: config.command,
      args: config.args,
      env: config.env,
      description: config.description,
      source: config.source,
    };
    await updateMCPConfig(config.id, data);
    loadMCPStatus();
  } catch (e) {
    config.enabled = !config.enabled;
  }
}

async function handleDeleteMCP(config) {
  try {
    const { proxy } = getCurrentInstance();
    await proxy.$modal.confirm(`确认删除 MCP 服务器"${config.name}"？`);
    await delMCPConfig(config.id);
    loadMCPConfigs();
    loadMCPStatus();
  } catch (e) { /* user cancel */ }
}

async function handleUpdateAgentConfig(agent) {
  try {
    await request({
      url: `/tools/ai/agent_configs/${agent.id}/`,
      method: "put",
      data: {
        name: agent.name,
        description: agent.description,
        max_rounds: agent.max_rounds,
        max_iterations: agent.max_iterations,
        enabled: agent.enabled,
      },
    });
  } catch (e) { /* ignore */ }
}

// ============ Skill 操作 ============

function showSkillAddDialog() {
  skillEditForm.id = null;
  skillEditForm.name = "";
  skillEditForm.description = "";
  skillEditForm.prompt = "";
  skillEditForm.enabled = true;
  skillEditForm.is_builtin = false;
  skillEditForm.version = "1.0.0";
  skillEditForm.order = 0;
  skillEditForm.agent_ids = [];
  skillEditVisible.value = true;
}

function handleEditSkill(skill) {
  skillEditForm.id = skill.id;
  skillEditForm.name = skill.name;
  skillEditForm.description = skill.description;
  skillEditForm.prompt = skill.prompt;
  skillEditForm.enabled = skill.enabled;
  skillEditForm.is_builtin = skill.is_builtin;
  skillEditForm.version = skill.version;
  skillEditForm.order = skill.order;
  skillEditForm.agent_ids = skill.agent_ids || [];
  skillEditVisible.value = true;
}

async function handleToggleSkill(skill) {
  try {
    await updateSkillConfig(skill.id, {
      name: skill.name,
      description: skill.description,
      prompt: skill.prompt,
      enabled: skill.enabled,
      version: skill.version,
      order: skill.order,
      agent_ids: skill.agent_ids || [],
    });
  } catch (e) {
    skill.enabled = !skill.enabled;
  }
}

async function handleDeleteSkill(skill) {
  try {
    const { proxy } = getCurrentInstance();
    await proxy.$modal.confirm(`确认删除技能"${skill.name}"？`);
    await deleteSkillConfig(skill.id);
    loadSkillConfigs();
  } catch (e) { /* user cancel */ }
}

async function handleSaveSkill() {
  try {
    const data = {
      name: skillEditForm.name,
      description: skillEditForm.description,
      prompt: skillEditForm.prompt,
      enabled: skillEditForm.enabled,
      version: skillEditForm.version,
      order: skillEditForm.order,
      agent_ids: skillEditForm.agent_ids,
    };
    if (skillEditForm.id) {
      await updateSkillConfig(skillEditForm.id, data);
    } else {
      await addSkillConfig(data);
    }
    skillEditVisible.value = false;
    loadSkillConfigs();
  } catch (e) { /* ignore */ }
}

// ============ Knowledge 操作 ============

async function loadKnowledgeBases() {
  try {
    const res = await listKnowledgeBases();
    knowledgeBases.value = res.data || [];
  } catch (e) { /* ignore */ }
}

async function loadAgentBindings() {
  try {
    const res = await listAgentBindings();
    agentBindings.value = res.data || [];
  } catch (e) { /* ignore */ }
}

function getKbAgentIds(kbId) {
  return agentBindings.value
    .filter(b => String(b.knowledge_base) === String(kbId))
    .map(b => b.id);
}

function getKbAgentNames(kbId) {
  const bindings = agentBindings.value.filter(b => String(b.knowledge_base) === String(kbId));
  return bindings.map(b => {
    const agent = agentConfigs.value.find(a => a.id === b.agent_config);
    return agent ? agent.name : "未知";
  });
}

async function handleCreateKnowledgeBase() {
  if (!kbAddForm.name.trim()) return;
  try {
    await addKnowledgeBase({ name: kbAddForm.name, description: kbAddForm.description });
    kbAddVisible.value = false;
    kbAddForm.name = "";
    kbAddForm.description = "";
    loadKnowledgeBases();
  } catch (e) { /* ignore */ }
}

async function handleDeleteKnowledgeBase(kb) {
  try {
    const { proxy } = getCurrentInstance();
    await proxy.$modal.confirm(`确认删除知识库"${kb.name}"？关联的文档和向量将一并删除。`);
    await deleteKnowledgeBase(kb.id);
    loadKnowledgeBases();
    loadAgentBindings();
  } catch (e) { /* user cancel */ }
}

async function handleToggleKbAgent(kbId, agentId) {
  const existing = agentBindings.value.find(
    b => String(b.knowledge_base) === String(kbId) && String(b.agent_config) === String(agentId)
  );
  if (existing) {
    try {
      await deleteAgentBinding(existing.id);
      loadAgentBindings();
    } catch (e) { /* ignore */ }
  } else {
    try {
      await addAgentBinding({ knowledge_base: kbId, agent_config: agentId, search_mode: "auto", priority: 0 });
      loadAgentBindings();
    } catch (e) { /* ignore */ }
  }
}

async function handleIngestApiDocs(kbId) {
  kbIngestLoading.value = true;
  try {
    const data = kbId ? { knowledge_base_id: kbId } : {};
    const res = await ingestApiDocs(data);
    if (res.code === 2000) {
      const { proxy } = getCurrentInstance();
      proxy.$modal.msgSuccess(`API 文档导入成功，共 ${res.data?.document_count || 0} 个端点`);
      loadKnowledgeBases();
      loadAgentBindings();
    } else {
      const { proxy } = getCurrentInstance();
      proxy.$modal.msgError(res.msg || "导入失败");
    }
  } catch (e) {
    const { proxy } = getCurrentInstance();
    proxy.$modal.msgError("导入失败: " + (e.message || "未知错误"));
  } finally {
    kbIngestLoading.value = false;
  }
}

async function handleAddFromUrl() {
  if (!kbUrlForm.knowledge_base_id || !kbUrlForm.url) return;
  try {
    await addFromUrl({
      knowledge_base_id: kbUrlForm.knowledge_base_id,
      url: kbUrlForm.url,
      title: kbUrlForm.title || kbUrlForm.url,
    });
    kbUrlVisible.value = false;
    kbUrlForm.knowledge_base_id = "";
    kbUrlForm.url = "";
    kbUrlForm.title = "";
    loadKnowledgeBases();
  } catch (e) { /* ignore */ }
}

async function handleAddFromText() {
  if (!kbTextForm.knowledge_base_id || !kbTextForm.text) return;
  try {
    await addFromText({
      knowledge_base_id: kbTextForm.knowledge_base_id,
      title: kbTextForm.title || "未命名文档",
      text: kbTextForm.text,
    });
    kbTextVisible.value = false;
    kbTextForm.knowledge_base_id = "";
    kbTextForm.title = "";
    kbTextForm.text = "";
    loadKnowledgeBases();
  } catch (e) { /* ignore */ }
}

function handleSave() {
  emit("save");
  visible.value = false;
}

// 打开设置时加载数据
watch(visible, (val) => {
  if (val) {
    loadMCPConfigs();
    loadMCPStatus();
    loadAgentConfigs();
    loadSkillConfigs();
    loadKnowledgeBases();
    loadAgentBindings();
  }
});
</script>

<style lang="scss" scoped>
.ai-setting-layout {
  display: flex;
  min-height: 320px;
}

.ai-setting-menu {
  width: 160px;
  border-right: 1px solid var(--el-border-color-lighter, #ebeef5);
  padding: 16px 8px;
  flex-shrink: 0;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.ai-setting-menu-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 10px 12px;
  font-size: 14px;
  color: var(--el-text-color-regular);
  cursor: pointer;
  border-radius: 8px;
  transition: all 0.25s ease;
  position: relative;

  &:hover {
    background: var(--el-fill-color-light, #f0f2f5);
    color: var(--el-color-primary, #409eff);
  }

  &.is-active {
    background: var(--el-color-primary-light-9, #ecf5ff);
    color: var(--el-color-primary, #409eff);
    font-weight: 600;

    &::before {
      content: "";
      position: absolute;
      left: 0;
      top: 50%;
      transform: translateY(-50%);
      width: 3px;
      height: 20px;
      border-radius: 0 3px 3px 0;
      background: var(--el-color-primary, #409eff);
    }

    .ai-setting-menu-icon {
      background: var(--el-color-primary, #409eff);
      color: #fff;
    }
  }
}

.ai-setting-menu-icon {
  width: 32px;
  height: 32px;
  border-radius: 8px;
  background: var(--el-fill-color-light, #f0f2f5);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  transition: all 0.25s ease;
}

.ai-setting-content {
  flex: 1;
  padding: 20px 24px;
  min-width: 0;
  overflow-y: auto;
  max-height: 480px;
}

.ai-setting-panel-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 20px;

  h3 {
    font-size: 16px;
    font-weight: 600;
    margin: 0;
    color: var(--el-text-color-primary);
  }
}

.ai-mcp-header-actions {
  display: flex;
  gap: 8px;
}

.ai-setting-form {
  .el-form-item { margin-bottom: 22px; }
}

.ai-form-tip {
  font-size: 12px;
  color: var(--el-text-color-placeholder, #a8abb2);
  line-height: 1.4;
  margin-top: 4px;
}

.ai-model-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  margin-top: 6px;
}

.ai-model-tag {
  display: inline-block;
  padding: 2px 10px;
  border-radius: 12px;
  font-size: 12px;
  cursor: pointer;
  border: 1px solid var(--el-border-color-lighter, #ebeef5);
  color: var(--el-text-color-secondary);
  background: var(--el-fill-color-blank, #fff);
  transition: all 0.2s;

  &:hover {
    border-color: var(--el-color-primary-light-5, #79bbff);
    color: var(--el-color-primary, #409eff);
  }

  &.is-active {
    background: var(--el-color-primary, #409eff);
    color: #fff;
    border-color: var(--el-color-primary, #409eff);
  }
}

.ai-token-presets {
  display: flex;
  gap: 6px;
  margin-top: 6px;
}

.ai-token-preset {
  display: inline-block;
  padding: 2px 10px;
  border-radius: 6px;
  font-size: 12px;
  cursor: pointer;
  border: 1px solid var(--el-border-color-lighter, #ebeef5);
  color: var(--el-text-color-secondary);
  background: var(--el-fill-color-blank, #fff);
  transition: all 0.2s;

  &:hover {
    border-color: var(--el-color-primary-light-5, #79bbff);
    color: var(--el-color-primary, #409eff);
  }

  &.is-active {
    background: var(--el-color-primary-light-9, #ecf5ff);
    color: var(--el-color-primary, #409eff);
    border-color: var(--el-color-primary-light-5, #79bbff);
    font-weight: 600;
  }
}

.ai-slider-row {
  display: flex;
  align-items: center;
  gap: 10px;
  width: 100%;
}

.ai-slider-label {
  font-size: 11px;
  color: var(--el-text-color-placeholder, #a8abb2);
  white-space: nowrap;
  min-width: 24px;
}

.ai-slider-value {
  font-size: 13px;
  color: var(--el-text-color-secondary);
  font-weight: 600;
  min-width: 28px;
  text-align: right;
}

.ai-llm-status {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  padding: 4px 10px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 500;
  transition: all 0.3s;

  &.is-green { background: var(--el-color-success-light-9, #f0f9eb); color: var(--el-color-success, #67c23a); }
  &.is-red { background: var(--el-color-danger-light-9, #fef0f0); color: var(--el-color-danger, #f56c6c); }
  &.is-yellow { background: var(--el-color-warning-light-9, #fdf6ec); color: var(--el-color-warning, #e6a23c); }
}

.ai-test-result {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 10px 14px;
  border-radius: 8px;
  font-size: 13px;
  margin-top: 8px;

  &.is-success { background: var(--el-color-success-light-9, #f0f9eb); color: var(--el-color-success, #67c23a); border: 1px solid var(--el-color-success-light-7, #c2e7b0); }
  &.is-error { background: var(--el-color-danger-light-9, #fef0f0); color: var(--el-color-danger, #f56c6c); border: 1px solid var(--el-color-danger-light-7, #fbc4c4); }
}

.ai-setting-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  width: 100%;
  padding-top: 12px;
  border-top: 1px solid var(--el-border-color-lighter, #ebeef5);
}

.ai-setting-footer-right {
  display: flex;
  gap: 8px;
}

// MCP 状态概览
.ai-mcp-status-bar {
  display: flex;
  gap: 16px;
  padding: 8px 14px;
  background: var(--el-fill-color-lighter, #fafafa);
  border-radius: 8px;
  margin-bottom: 12px;
  font-size: 13px;
  color: var(--el-text-color-secondary);
}

.ai-mcp-status-item {
  display: flex;
  align-items: center;
  gap: 4px;
}

.ai-mcp-status-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  display: inline-block;

  &.is-green { background: var(--el-color-success, #67c23a); }
  &.is-gray { background: var(--el-text-color-placeholder, #c0c4cc); }
}

// MCP 样式
.ai-mcp-empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 48px 20px;
  text-align: center;

  p { margin: 12px 0 4px; font-size: 14px; color: var(--el-text-color-secondary); }
  span { font-size: 12px; color: var(--el-text-color-placeholder); }
}

.ai-mcp-empty-hint {
  margin-top: 8px !important;
  color: var(--el-color-primary, #409eff) !important;
}

.ai-mcp-empty-icon {
  width: 72px;
  height: 72px;
  border-radius: 50%;
  background: var(--el-fill-color-light, #f0f2f5);
  display: flex;
  align-items: center;
  justify-content: center;
  color: var(--el-text-color-placeholder, #c0c4cc);
}

.ai-mcp-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.ai-mcp-card {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 14px 12px 0;
  border: 1px solid var(--el-border-color-lighter, #ebeef5);
  border-radius: 10px;
  transition: all 0.25s ease;
  position: relative;
  overflow: hidden;

  &:hover { border-color: var(--el-border-color, #dcdfe6); box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06); transform: translateY(-1px); }
}

.ai-mcp-card-indicator {
  width: 3px;
  align-self: stretch;
  flex-shrink: 0;
  background: var(--el-fill-color-light, #e4e7ed);
  border-radius: 0 2px 2px 0;
  margin-right: 14px;
  transition: background 0.25s;

  .ai-mcp-card.is-enabled & { background: var(--el-color-success, #67c23a); }
}

.ai-mcp-card-left {
  display: flex;
  align-items: center;
  gap: 12px;
  min-width: 0;
  flex: 1;
}

.ai-mcp-card-icon {
  width: 36px;
  height: 36px;
  border-radius: 8px;
  background: var(--el-color-primary-light-9, #ecf5ff);
  color: var(--el-color-primary, #409eff);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  transition: all 0.25s;

  &.is-off { background: var(--el-fill-color-light, #f0f2f5); color: var(--el-text-color-placeholder, #c0c4cc); }
}

.ai-mcp-card-info { min-width: 0; flex: 1; }

.ai-mcp-card-name {
  font-size: 14px;
  font-weight: 600;
  color: var(--el-text-color-primary);
  display: flex;
  align-items: center;
  gap: 6px;
}

.ai-mcp-badge {
  font-size: 11px;
  padding: 1px 6px;
  border-radius: 4px;
  font-weight: 400;

  &.is-enabled { background: var(--el-color-success-light-9, #f0f9eb); color: var(--el-color-success, #67c23a); }
  &.is-disabled { background: var(--el-fill-color-light, #f0f2f5); color: var(--el-text-color-placeholder, #a8abb2); }
  &.is-builtin { background: var(--el-color-primary-light-9, #ecf5ff); color: var(--el-color-primary, #409eff); }
}

.ai-mcp-card-url {
  font-size: 12px;
  color: var(--el-text-color-secondary);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  margin-top: 2px;

  code {
    background: var(--el-fill-color-light, #f0f2f5);
    padding: 1px 4px;
    border-radius: 3px;
    font-size: 11px;
  }
}

.ai-mcp-card-desc {
  font-size: 12px;
  color: var(--el-text-color-placeholder, #a8abb2);
  margin-top: 2px;
}

.ai-mcp-card-conn {
  display: flex;
  align-items: center;
  gap: 4px;
  margin-top: 4px;
  font-size: 11px;
}

.ai-mcp-conn-dot {
  width: 6px;
  height: 6px;
  border-radius: 50%;
  display: inline-block;

  &.is-green { background: var(--el-color-success, #67c23a); }
  &.is-amber { background: var(--el-color-warning, #e6a23c); }
  &.is-gray { background: var(--el-text-color-placeholder, #c0c4cc); }
}

.ai-mcp-conn-text {
  color: var(--el-text-color-secondary);
}

.ai-mcp-conn-error {
  color: var(--el-color-warning, #e6a23c);
  margin-left: 4px;
}

.ai-mcp-card-actions {
  display: flex;
  align-items: center;
  gap: 8px;
  flex-shrink: 0;
}

.ai-mcp-card-delete {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 28px;
  height: 28px;
  border-radius: 6px;
  cursor: pointer;
  color: var(--el-text-color-placeholder);
  transition: all 0.2s;

  &:hover { color: var(--el-color-danger, #f56c6c); background: var(--el-color-danger-light-9, #fef0f0); }
}

.ai-mcp-security-tip {
  display: flex;
  align-items: center;
  gap: 6px;
  margin-top: 16px;
  padding: 8px 12px;
  background: var(--el-color-warning-light-9, #fdf6ec);
  border-radius: 8px;
  font-size: 12px;
  color: var(--el-color-warning-dark-2, #b88230);
}

.ai-mcp-add-form {
  .el-form-item { margin-bottom: 20px; }
}

.ai-auth-type-group {
  display: flex;
  gap: 0;
  border: 1px solid var(--el-border-color, #dcdfe6);
  border-radius: 8px;
  overflow: hidden;
}

.ai-auth-type-btn {
  padding: 6px 16px;
  font-size: 13px;
  cursor: pointer;
  border: none;
  background: var(--el-fill-color-blank, #fff);
  color: var(--el-text-color-regular);
  transition: all 0.2s;
  border-right: 1px solid var(--el-border-color-lighter, #ebeef5);

  &:last-child { border-right: none; }
  &:hover { background: var(--el-fill-color-light, #f0f2f5); }
  &.is-active { background: var(--el-color-primary, #409eff); color: #fff; }
}

// JSON 导入
.ai-mcp-json-hint {
  font-size: 13px;
  color: var(--el-text-color-secondary);
  margin-bottom: 12px;
  line-height: 1.5;
}

.ai-mcp-json-error {
  margin-top: 8px;
  padding: 6px 10px;
  background: var(--el-color-danger-light-9, #fef0f0);
  color: var(--el-color-danger, #f56c6c);
  border-radius: 6px;
  font-size: 12px;
}

// 预设列表
.ai-mcp-preset-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.ai-mcp-preset-card {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px;
  border: 1px solid var(--el-border-color-lighter, #ebeef5);
  border-radius: 8px;
  transition: all 0.2s;

  &.is-added { opacity: 0.6; }
}

.ai-mcp-preset-info { flex: 1; min-width: 0; }

.ai-mcp-preset-name {
  font-weight: 600;
  font-size: 14px;
  color: var(--el-text-color-primary);
}

.ai-mcp-preset-desc {
  font-size: 12px;
  color: var(--el-text-color-secondary);
  margin-top: 2px;
}

.ai-mcp-preset-cmd {
  margin-top: 4px;

  code {
    background: var(--el-fill-color-light, #f0f2f5);
    padding: 2px 6px;
    border-radius: 3px;
    font-size: 11px;
    color: var(--el-text-color-secondary);
  }
}

// Agent config styles
.ai-agent-config-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.ai-agent-config-card {
  border: 1px solid var(--el-border-color-lighter, #ebeef5);
  border-radius: 10px;
  overflow: hidden;
  transition: all 0.2s;

  &:hover { border-color: var(--el-border-color, #dcdfe6); }
}

.ai-agent-config-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 14px;
  background: var(--el-fill-color-lighter, #fafafa);
  border-bottom: 1px solid var(--el-border-color-lighter, #ebeef5);
}

.ai-agent-config-name {
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 600;
  font-size: 14px;
}

.ai-agent-config-type {
  font-size: 11px;
  padding: 1px 6px;
  border-radius: 4px;
  background: var(--el-color-primary-light-9, #ecf5ff);
  color: var(--el-color-primary, #409eff);
  font-weight: 400;
}

.ai-agent-config-body {
  padding: 12px 14px;
}

// Skill 样式
.ai-skill-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.ai-skill-card {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 14px;
  border: 1px solid var(--el-border-color-lighter, #ebeef5);
  border-radius: 10px;
  transition: all 0.2s;

  &:hover { border-color: var(--el-border-color, #dcdfe6); }

  &.is-enabled {
    border-left: 3px solid var(--el-color-success, #67c23a);
  }
}

.ai-skill-card-left {
  display: flex;
  align-items: center;
  gap: 12px;
  min-width: 0;
  flex: 1;
}

.ai-skill-card-icon {
  width: 36px;
  height: 36px;
  border-radius: 8px;
  background: var(--el-color-primary-light-9, #ecf5ff);
  color: var(--el-color-primary, #409eff);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;

  &.is-off { background: var(--el-fill-color-light, #f0f2f5); color: var(--el-text-color-placeholder, #c0c4cc); }
}

.ai-skill-card-info { min-width: 0; flex: 1; }

.ai-skill-card-name {
  font-size: 14px;
  font-weight: 600;
  color: var(--el-text-color-primary);
  display: flex;
  align-items: center;
  gap: 6px;
}

.ai-skill-version {
  font-size: 11px;
  color: var(--el-text-color-placeholder, #a8abb2);
  font-weight: 400;
}

.ai-skill-card-desc {
  font-size: 12px;
  color: var(--el-text-color-secondary);
  margin-top: 2px;
}

.ai-skill-card-actions {
  display: flex;
  align-items: center;
  gap: 8px;
  flex-shrink: 0;
}

// 过渡动画
.ai-fade-slide-enter-active,
.ai-fade-slide-leave-active { transition: all 0.2s ease; }
.ai-fade-slide-enter-from { opacity: 0; transform: translateX(8px); }
.ai-fade-slide-leave-to { opacity: 0; transform: translateX(-8px); }

// 知识库样式
.ai-kb-agent-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 4px;
  margin-top: 4px;
}

.ai-kb-agent-tag {
  font-size: 11px;
  padding: 1px 6px;
  border-radius: 4px;
  background: var(--el-color-success-light-9, #f0f9eb);
  color: var(--el-color-success, #67c23a);
}

.ai-kb-binding-section {
  margin-top: 20px;
  padding-top: 16px;
  border-top: 1px solid var(--el-border-color-lighter, #ebeef5);
}

.ai-kb-binding-title {
  font-size: 14px;
  font-weight: 600;
  color: var(--el-text-color-primary);
  margin-bottom: 4px;
}

.ai-kb-binding-hint {
  font-size: 12px;
  color: var(--el-text-color-placeholder, #a8abb2);
  margin-bottom: 12px;
}

.ai-kb-binding-grid {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.ai-kb-binding-row {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 6px 0;
}

.ai-kb-binding-agent {
  font-size: 13px;
  font-weight: 500;
  color: var(--el-text-color-regular);
  min-width: 80px;
  flex-shrink: 0;
}

.ai-kb-binding-checks {
  display: flex;
  flex-wrap: wrap;
  gap: 4px;
}
</style>
