<template>
  <div class="ai-sidebar" :class="{ 'is-collapsed': collapsed }">
    <div class="ai-sidebar-inner">
      <div class="ai-sidebar-header">
        <span class="ai-sidebar-title">历史对话</span>
        <el-tooltip content="新建对话" placement="top">
          <el-icon class="ai-sidebar-new-btn" :size="14" @click="$emit('new')">
            <Plus />
          </el-icon>
        </el-tooltip>
      </div>
      <el-scrollbar class="ai-sidebar-list">
        <div
          v-for="conv in conversations"
          :key="conv.id"
          class="ai-sidebar-item"
          :class="{ 'is-active': currentId === conv.id }"
          @click="$emit('select', conv)"
        >
          <el-icon class="ai-sidebar-item-icon" :size="14"><ChatDotRound /></el-icon>
          <div class="ai-sidebar-item-info">
            <div class="ai-sidebar-item-title">{{ conv.title }}</div>
            <div class="ai-sidebar-item-meta">{{ formatRelativeTime(conv.update_time) }}</div>
          </div>
          <el-icon
            class="ai-sidebar-item-delete"
            @click.stop="$emit('delete', conv)"
            :size="12"
          >
            <Delete />
          </el-icon>
        </div>
        <div v-if="conversations.length === 0" class="ai-sidebar-empty">
          <el-icon :size="28" color="#dcdfe6"><ChatDotRound /></el-icon>
          <span>暂无对话</span>
        </div>
      </el-scrollbar>
    </div>
  </div>
</template>

<script setup>
import { ChatDotRound, Plus, Delete } from "@element-plus/icons-vue";

defineProps({
  conversations: { type: Array, default: () => [] },
  currentId: { type: [String, null], default: null },
  collapsed: { type: Boolean, default: false },
});

defineEmits(["new", "select", "delete"]);

function formatRelativeTime(timeStr) {
  if (!timeStr) return "";
  const date = new Date(timeStr);
  const now = new Date();
  const diff = now - date;
  const minutes = Math.floor(diff / 60000);
  const hours = Math.floor(diff / 3600000);
  const days = Math.floor(diff / 86400000);
  if (minutes < 1) return "刚刚";
  if (minutes < 60) return `${minutes}分钟前`;
  if (hours < 24) return `${hours}小时前`;
  if (days < 7) return `${days}天前`;
  return timeStr.substring(0, 10);
}
</script>

<style lang="scss" scoped>
.ai-sidebar {
  width: 220px;
  border-right: 1px solid var(--el-border-color-lighter, #ebeef5);
  flex-shrink: 0;
  transition: width 0.2s ease;
  overflow: hidden;

  &.is-collapsed {
    width: 0;
    border-right: none;
  }
}

.ai-sidebar-inner {
  width: 220px;
  height: 100%;
  display: flex;
  flex-direction: column;
}

.ai-sidebar-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 14px;
  border-bottom: 1px solid var(--el-border-color-lighter, #ebeef5);
}

.ai-sidebar-title {
  font-size: 13px;
  font-weight: 600;
  color: var(--el-text-color-secondary);
}

.ai-sidebar-new-btn {
  cursor: pointer;
  color: var(--el-text-color-placeholder);
  transition: color 0.2s;

  &:hover {
    color: var(--el-color-primary);
  }
}

.ai-sidebar-list {
  flex: 1;
  overflow: hidden;
}

.ai-sidebar-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 14px;
  cursor: pointer;
  transition: all 0.2s;
  border-right: 2px solid transparent;

  &:hover {
    background: var(--el-fill-color-light, #f0f2f5);
  }

  &.is-active {
    background: var(--el-color-primary-light-9, #ecf5ff);
    border-right-color: var(--el-color-primary, #409eff);
  }

  &:hover .ai-sidebar-item-delete {
    opacity: 1;
  }
}

.ai-sidebar-item-icon {
  color: var(--el-text-color-placeholder);
  flex-shrink: 0;
}

.ai-sidebar-item-info {
  flex: 1;
  min-width: 0;
}

.ai-sidebar-item-title {
  font-size: 13px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  color: var(--el-text-color-primary);
}

.ai-sidebar-item-meta {
  font-size: 11px;
  color: var(--el-text-color-placeholder);
  margin-top: 2px;
}

.ai-sidebar-item-delete {
  color: var(--el-text-color-placeholder);
  flex-shrink: 0;
  opacity: 0;
  transition: all 0.2s;

  &:hover {
    color: var(--el-color-danger);
  }
}

.ai-sidebar-empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
  gap: 8px;

  span {
    font-size: 12px;
    color: var(--el-text-color-placeholder);
  }
}
</style>
