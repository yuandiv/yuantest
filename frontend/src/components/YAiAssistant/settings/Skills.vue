<template>
  <div class="ai-setting-panel">
    <div class="ai-setting-panel-header">
      <h3>技能管理</h3>
      <el-button type="primary" size="small" @click="$emit('add')">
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
          <el-switch :model-value="skill.enabled" size="small" @change="$emit('toggle', skill)" />
          <span class="ai-mcp-card-delete" @click="$emit('edit', skill)"><el-icon :size="14"><Edit /></el-icon></span>
          <span v-if="!skill.is_builtin" class="ai-mcp-card-delete" @click="$emit('delete', skill)"><el-icon :size="14"><Delete /></el-icon></span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
defineProps({
  skillConfigs: { type: Array, default: () => [] },
})
defineEmits(['add', 'edit', 'toggle', 'delete'])
</script>
