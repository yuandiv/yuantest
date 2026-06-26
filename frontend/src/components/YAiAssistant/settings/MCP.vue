<template>
  <div class="ai-setting-panel">
    <div class="ai-setting-panel-header">
      <h3>MCP 服务器</h3>
      <div class="ai-mcp-header-actions">
        <el-button size="small" @click="$emit('refresh-status')" :loading="mcpStatusLoading">
          <el-icon :size="12" style="margin-right: 4px"><Refresh /></el-icon>刷新状态
        </el-button>
        <el-dropdown trigger="click" @command="handleAddCommand">
          <el-button type="primary" size="small">
            <el-icon :size="12" style="margin-right: 4px"><Plus /></el-icon>添加
          </el-button>
          <template #dropdown>
            <el-dropdown-menu>
              <el-dropdown-item command="manual">手动添加</el-dropdown-item>
              <el-dropdown-item command="json">JSON 导入</el-dropdown-item>
            </el-dropdown-menu>
          </template>
        </el-dropdown>
      </div>
    </div>
    <div v-if="mcpStatus" class="ai-mcp-status-bar">
      <span class="ai-mcp-status-item"><span class="ai-mcp-status-dot is-green"></span>已连接 {{ mcpStatus.connected_count }}</span>
      <span class="ai-mcp-status-item"><span class="ai-mcp-status-dot is-gray"></span>总计 {{ mcpStatus.total_count }}</span>
      <span class="ai-mcp-status-item">工具数 {{ mcpStatus.total_tools }}</span>
    </div>
    <div v-if="mcpConfigs.length === 0" class="ai-mcp-empty-state">
      <div class="ai-mcp-empty-icon"><el-icon :size="40"><Connection /></el-icon></div>
      <p>暂无 MCP 服务器配置</p>
      <span>添加 MCP 服务器可扩展 AI 助手的工具能力</span>
      <span class="ai-mcp-empty-hint">点击右下角添加按钮开始配置</span>
    </div>
    <div v-else class="ai-mcp-list">
      <div v-for="config in mcpConfigs" :key="config.id" class="ai-mcp-card" :class="{ 'is-enabled': config.enabled }">
        <div class="ai-mcp-card-indicator"></div>
        <div class="ai-mcp-card-left">
          <div class="ai-mcp-card-icon" :class="{ 'is-off': !config.enabled }">
            <el-icon :size="18"><Monitor v-if="config.transport_type === 'stdio'" /><Connection v-else /></el-icon>
          </div>
          <div class="ai-mcp-card-info">
            <div class="ai-mcp-card-name">
              {{ config.name }}
              <span v-if="config.source === 'builtin'" class="ai-mcp-badge is-builtin">内置</span>
              <span v-else-if="config.enabled" class="ai-mcp-badge is-enabled">已启用</span>
              <span v-else class="ai-mcp-badge is-disabled">已禁用</span>
            </div>
            <div class="ai-mcp-card-url">
              <template v-if="config.transport_type === 'stdio'"><code>{{ config.command }} {{ (config.args || []).join(' ') }}</code></template>
              <template v-else>{{ config.server_url }}</template>
            </div>
            <div v-if="config.description" class="ai-mcp-card-desc">{{ config.description }}</div>
            <div v-if="getServerStatus(config.name)" class="ai-mcp-card-conn">
              <span class="ai-mcp-conn-dot" :class="{ 'is-green': getServerStatus(config.name)?.connected, 'is-amber': getServerStatus(config.name)?.enabled && !getServerStatus(config.name)?.connected, 'is-gray': !getServerStatus(config.name)?.enabled }"></span>
              <span class="ai-mcp-conn-text">{{ getServerStatus(config.name)?.connected ? `已连接 (${getServerStatus(config.name)?.tool_count} 工具)` : getServerStatus(config.name)?.enabled ? '连接异常' : '已禁用' }}</span>
              <span v-if="getServerStatus(config.name)?.error" class="ai-mcp-conn-error">{{ getServerStatus(config.name).error }}</span>
            </div>
          </div>
        </div>
        <div class="ai-mcp-card-actions">
          <el-switch :model-value="config.enabled" size="small" @change="$emit('toggle', config)" />
          <span class="ai-mcp-card-delete" @click="$emit('delete', config)"><el-icon :size="14"><Delete /></el-icon></span>
        </div>
      </div>
    </div>
    <div class="ai-mcp-security-tip">
      <el-icon :size="14"><Warning /></el-icon>
      <span>配置 MCP 服务器前请确认来源，甄别安全风险</span>
    </div>
  </div>
</template>

<script setup>
defineProps({
  mcpConfigs: { type: Array, default: () => [] },
  mcpStatus: { type: Object, default: null },
  mcpStatusLoading: { type: Boolean, default: false },
})
const emit = defineEmits(['refresh-status', 'add-manual', 'add-json', 'toggle', 'delete'])

function handleAddCommand(cmd) {
  if (cmd === 'manual') emit('add-manual')
  else if (cmd === 'json') emit('add-json')
}

function getServerStatus(name) {
  // resolved via parent's mcpStatus prop
  return null
}
</script>
