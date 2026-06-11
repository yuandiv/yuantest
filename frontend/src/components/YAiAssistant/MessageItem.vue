<template>
  <div class="ai-message" :class="[
    `ai-message-${msg.role}`,
    { 'ai-message-intermediate': isIntermediateReply }
  ]">
    <div class="ai-message-avatar">
      <el-icon v-if="msg.role === 'user'" :size="16"><User /></el-icon>
      <el-icon v-else :size="16"><Monitor /></el-icon>
    </div>
    <div class="ai-message-content">
      <!-- 思考过程展示 -->
      <div
        v-if="msg.role === 'thinking'"
        class="ai-thinking-block"
        :class="{ 'is-streaming': msg.thinkingStreaming }"
      >
        <div
          class="ai-thinking-header"
          @click="msg.thinkingExpanded = !msg.thinkingExpanded"
        >
          <el-icon
            :size="12"
            class="ai-thinking-icon"
            :class="{ 'is-pulsing': msg.thinkingStreaming }"
          ><CaretRight /></el-icon>
          <span>{{
            msg.thinkingStreaming
              ? "正在思考..."
              : "思考过程"
          }}</span>
          <span
            v-if="!msg.thinkingExpanded && !msg.thinkingStreaming"
            class="ai-thinking-preview"
            >{{ msg.content.substring(0, 80)
            }}{{ msg.content.length > 80 ? "..." : "" }}</span
          >
          <el-icon
            :size="12"
            class="ai-thinking-toggle"
            :class="{ 'is-expanded': msg.thinkingExpanded }"
          >
            <ArrowDown />
          </el-icon>
        </div>
        <div v-show="msg.thinkingExpanded" class="ai-thinking-content">
          {{ msg.content }}
        </div>
      </div>

      <!-- 执行计划展示 -->
      <div v-if="msg.role === 'plan'" class="ai-plan-block">
        <div
          class="ai-plan-header"
          @click="msg.planExpanded = !msg.planExpanded"
        >
          <el-icon :size="12" style="color: var(--el-color-primary, #409eff)"><List /></el-icon>
          <span>执行计划</span>
          <span
            v-if="msg.planReason && !msg.planExpanded"
            class="ai-plan-reason-preview"
            >{{ msg.planReason }}</span
          >
          <el-icon
            :size="12"
            class="ai-plan-toggle"
            :class="{ 'is-expanded': msg.planExpanded }"
          >
            <ArrowDown />
          </el-icon>
        </div>
        <div v-if="msg.planReason" v-show="msg.planExpanded" class="ai-plan-reason">
          <span class="ai-plan-label">规划原因:</span>
          <span>{{ msg.planReason }}</span>
        </div>
        <div v-show="msg.planExpanded" class="ai-plan-steps">
          <div v-for="(step, si) in msg.planSteps" :key="si" class="ai-plan-step">
            <span class="ai-plan-step-num">{{ step.step || si + 1 }}</span>
            <div class="ai-plan-step-info">
              <span class="ai-plan-step-desc">{{ step.description }}</span>
              <span class="ai-plan-step-tool">{{ getToolDisplayName(step.action) }}</span>
            </div>
          </div>
        </div>
      </div>

      <!-- 知识库检索结果提示 -->
      <div v-if="msg.role === 'knowledge'" class="ai-knowledge-block">
        <div class="ai-knowledge-header">
          <el-icon :size="12" style="color: var(--el-color-success, #67c23a)"><Reading /></el-icon>
          <span>已检索 {{ msg.total }} 条相关知识</span>
        </div>
        <div v-if="msg.sources && msg.sources.length" class="ai-knowledge-sources">
          <span v-for="(src, si) in msg.sources" :key="si" class="ai-knowledge-source">
            {{ src.title }} ({{ (src.score * 100).toFixed(0) }}%)
          </span>
        </div>
      </div>

      <!-- 工具调用展示 -->
      <div
        v-if="msg.role === 'tool'"
        class="ai-tool-block"
        :class="{ 'is-done': msg.toolResult }"
      >
        <div class="ai-tool-header" @click="msg.toolExpanded = !msg.toolExpanded">
          <el-icon v-if="!msg.toolResult" :size="12" class="is-spinning"><Loading /></el-icon>
          <el-icon v-else :size="12" style="color: var(--el-color-success, #67c23a)"><CircleCheck /></el-icon>
          <span>{{ msg.toolName || "工具调用" }}</span>
          <span v-if="!msg.toolExpanded" class="ai-tool-summary">{{ getToolArgSummary(msg.toolArgs) }}</span>
          <el-icon :size="12" class="ai-tool-toggle" :class="{ 'is-expanded': msg.toolExpanded }">
            <ArrowDown />
          </el-icon>
        </div>
        <div v-if="msg.toolExpanded" class="ai-tool-detail">
          <div v-if="msg.toolArgs" class="ai-tool-args">
            <span class="ai-tool-label">参数:</span>
            <pre>{{ formatJSON(msg.toolArgs) }}</pre>
          </div>
          <div v-if="msg.toolResult" class="ai-tool-result">
            <span class="ai-tool-label">结果:</span>
            <pre>{{ formatJSON(msg.toolResult) }}</pre>
          </div>
        </div>
      </div>

      <!-- 文本内容 -->
      <div
        v-if="msg.content && msg.role !== 'thinking'"
        class="ai-message-text"
      >
        <MarkdownContent :content="msg.content" />
      </div>
    </div>
  </div>
</template>

<script setup>
import {
  User, Monitor, CaretRight, ArrowDown, List,
  Loading, CircleCheck, Reading,
} from "@element-plus/icons-vue";
import MarkdownContent from "./MarkdownContent.vue";

defineProps({
  msg: { type: Object, required: true },
  isFinalReply: { type: Boolean, default: false },
  isIntermediateReply: { type: Boolean, default: false },
});

function getToolDisplayName(name) {
  const map = {
    query_objects: "查询对象",
    create_objects: "创建对象",
    batch_create: "批量创建",
    update_object: "更新对象",
    delete_object: "删除对象",
    analyze_data: "分析数据",
    discover_implicit_requirements: "隐含需求",
    transition_bug_status: "缺陷流转",
    transition_requirement_status: "需求流转",
    get_schema: "获取结构",
    execute_test_job: "执行测试",
    search_knowledge_base: "搜索知识库",
    generate_and_validate_script: "生成脚本",
  };
  if (name && name.startsWith("mcp__")) {
    const parts = name.split("__");
    return `MCP: ${parts[parts.length - 1]}`;
  }
  return map[name] || name;
}

function getToolArgSummary(args) {
  if (!args || typeof args !== "object") return "";
  const priorityKeys = ["object_type", "object_id", "group_by", "name", "query", "file_path", "url"];
  for (const key of priorityKeys) {
    if (args[key] !== undefined) {
      const val = String(args[key]);
      return val.length > 30 ? val.substring(0, 30) + "..." : val;
    }
  }
  const firstKey = Object.keys(args)[0];
  if (firstKey) {
    const val = String(args[firstKey]);
    return val.length > 30 ? val.substring(0, 30) + "..." : val;
  }
  return "";
}

function formatJSON(obj) {
  if (!obj) return "";
  try {
    return JSON.stringify(obj, null, 2);
  } catch (e) {
    return String(obj);
  }
}
</script>

<style lang="scss" scoped>
.ai-message {
  display: flex;
  margin-bottom: 16px;
  gap: 8px;

  &-user {
    flex-direction: row-reverse;

    .ai-message-avatar {
      background: var(--el-color-primary, #409eff);
      color: #fff;
    }

    .ai-message-content {
      align-items: flex-end;
    }

    .ai-message-text {
      background: var(--el-color-primary, #409eff);
      color: #fff;
      border-radius: 12px 12px 2px 12px;
    }
  }

  &-assistant {
    .ai-message-avatar {
      background: var(--el-fill-color-light, #f0f2f5);
      color: var(--el-color-primary, #409eff);
    }

    .ai-message-text {
      background: var(--el-fill-color-light, #f0f2f5);
      border-radius: 12px 12px 12px 2px;
    }
  }

  // 中间回复轻量样式
  &-intermediate.ai-message-assistant {
    .ai-message-text {
      background: var(--el-fill-color-lighter, #fafafa);
      font-size: 13px;
      color: var(--el-text-color-secondary);
      border-left: 3px solid var(--el-color-primary-light-5, #79bbff);
      border-radius: 2px 12px 12px 2px;
    }
  }

  &-tool {
    .ai-message-avatar {
      background: var(--el-color-warning-light-5, #fdf6ec);
      color: var(--el-color-warning, #e6a23c);
    }
  }

  &-plan {
    .ai-message-avatar {
      background: #f3f0ff;
      color: #7c5cfc;
    }
  }

  &-knowledge {
    .ai-message-avatar {
      background: var(--el-color-success-light-9, #f0f9eb);
      color: var(--el-color-success, #67c23a);
    }
  }
}

.ai-message-avatar {
  width: 28px;
  height: 28px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.ai-message-content {
  display: flex;
  flex-direction: column;
  max-width: 80%;
  min-width: 0;
}

.ai-message-text {
  padding: 10px 14px;
  font-size: 14px;
  line-height: 1.6;
  word-break: break-word;
  overflow: hidden;
}

// 思考过程样式
.ai-thinking-block {
  margin-bottom: 8px;
  border: 1px solid var(--el-color-info-light-7, #c0c4cc);
  border-radius: 8px;
  overflow: hidden;
  background: var(--el-color-info-light-9, #f4f4f5);

  &.is-streaming {
    border-color: var(--el-color-primary-light-5, #79bbff);
    background: var(--el-color-primary-light-9, #ecf5ff);
  }
}

.ai-thinking-icon {
  &.is-pulsing {
    animation: thinking-pulse 1.5s ease-in-out infinite;
    color: var(--el-color-primary, #409eff);
  }
}

@keyframes thinking-pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.3; }
}

.ai-thinking-preview {
  font-size: 11px;
  color: var(--el-text-color-placeholder, #a8abb2);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  max-width: 250px;
  margin-left: 4px;
}

.ai-thinking-header {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 10px;
  font-size: 12px;
  color: var(--el-text-color-secondary);
  cursor: pointer;
  user-select: none;

  &:hover {
    background: var(--el-color-info-light-8, #e9e9eb);
  }
}

.ai-thinking-toggle {
  margin-left: auto;
  transition: transform 0.2s;
  &.is-expanded { transform: rotate(180deg); }
}

.ai-thinking-content {
  padding: 8px 10px;
  font-size: 12px;
  color: var(--el-text-color-regular);
  line-height: 1.6;
  white-space: pre-wrap;
  max-height: 200px;
  overflow-y: auto;
  border-top: 1px solid var(--el-color-info-light-7, #c0c4cc);
}

// 执行计划样式
.ai-plan-block {
  margin-bottom: 8px;
  border: 1px solid #d0c6f0;
  border-radius: 8px;
  overflow: hidden;
  background: #f3f0ff;
}

.ai-plan-header {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 10px;
  font-size: 12px;
  color: #7c5cfc;
  cursor: pointer;
  user-select: none;
  font-weight: 600;

  &:hover { background: #e8e2ff; }
}

.ai-plan-reason-preview {
  font-size: 11px;
  color: var(--el-text-color-placeholder, #a8abb2);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  max-width: 250px;
  font-weight: 400;
}

.ai-plan-toggle {
  margin-left: auto;
  transition: transform 0.2s;
  &.is-expanded { transform: rotate(180deg); }
}

.ai-plan-reason {
  padding: 6px 10px;
  font-size: 12px;
  color: var(--el-text-color-regular);
  line-height: 1.5;
  border-top: 1px solid #d0c6f0;
  background: #ece7ff;
}

.ai-plan-label {
  font-weight: 600;
  font-size: 11px;
  color: var(--el-text-color-secondary);
  margin-right: 4px;
}

.ai-plan-steps {
  padding: 6px 10px;
  border-top: 1px solid #d0c6f0;
}

.ai-plan-step {
  display: flex;
  align-items: flex-start;
  gap: 8px;
  padding: 5px 0;

  & + .ai-plan-step { border-top: 1px dashed #d0c6f0; }
}

.ai-plan-step-num {
  width: 20px;
  height: 20px;
  border-radius: 50%;
  background: #7c5cfc;
  color: #fff;
  font-size: 11px;
  font-weight: 600;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.ai-plan-step-info {
  display: flex;
  flex-direction: column;
  gap: 2px;
  min-width: 0;
}

.ai-plan-step-desc {
  font-size: 12px;
  color: var(--el-text-color-primary);
  line-height: 1.4;
}

.ai-plan-step-tool {
  font-size: 11px;
  color: #7c5cfc;
  font-weight: 500;
}

// 知识库检索样式
.ai-knowledge-block {
  margin-bottom: 8px;
  border: 1px solid var(--el-color-success-light-7, #c2e7b0);
  border-radius: 8px;
  overflow: hidden;
  background: var(--el-color-success-light-9, #f0f9eb);
}

.ai-knowledge-header {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 10px;
  font-size: 12px;
  color: var(--el-color-success, #67c23a);
  font-weight: 500;
}

.ai-knowledge-sources {
  padding: 4px 10px 6px;
  display: flex;
  flex-wrap: wrap;
  gap: 4px;
}

.ai-knowledge-source {
  font-size: 11px;
  color: var(--el-text-color-secondary);
  background: var(--el-color-success-light-8, #e1f3d8);
  padding: 2px 6px;
  border-radius: 4px;
}

// 工具调用样式
.ai-tool-block {
  margin-bottom: 8px;
  border: 1px solid var(--el-color-warning-light-7, #f5dab1);
  border-radius: 8px;
  overflow: hidden;
  background: var(--el-color-warning-light-9, #fdf6ec);

  &.is-done {
    border-color: var(--el-color-success-light-7, #c2e7b0);
    background: var(--el-color-success-light-9, #f0f9eb);
  }
}

.ai-tool-header {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 10px;
  font-size: 12px;
  color: var(--el-color-warning, #e6a23c);
  cursor: pointer;
  user-select: none;

  &:hover { background: var(--el-color-warning-light-8, #faecd8); }

  .is-spinning { animation: rotating 1.5s linear infinite; }
}

.ai-tool-summary {
  font-size: 11px;
  color: var(--el-text-color-placeholder, #a8abb2);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  max-width: 200px;
}

.ai-tool-toggle {
  margin-left: auto;
  transition: transform 0.2s;
  &.is-expanded { transform: rotate(180deg); }
}

.ai-tool-detail {
  padding: 8px 10px;
  border-top: 1px solid var(--el-color-warning-light-7, #f5dab1);
}

.ai-tool-label {
  font-weight: 600;
  font-size: 11px;
  color: var(--el-text-color-secondary);
  display: block;
  margin-bottom: 4px;
}

.ai-tool-args,
.ai-tool-result {
  margin-bottom: 8px;

  pre {
    font-size: 11px;
    line-height: 1.4;
    margin: 0;
    padding: 6px 8px;
    background: var(--el-fill-color-lighter, #fafafa);
    border-radius: 4px;
    overflow-x: auto;
    max-height: 150px;
    overflow-y: auto;
  }
}

.ai-tool-result { margin-bottom: 0; }

@keyframes rotating {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}
</style>
