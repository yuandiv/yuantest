<template>
  <el-scrollbar ref="scrollbarRef" class="ai-message-list">
    <!-- 空状态 -->
    <div v-if="rounds.length === 0" class="ai-empty">
      <div class="ai-empty-icon">
        <el-icon :size="48" color="#c0c4cc"><ChatDotRound /></el-icon>
      </div>
      <p class="ai-empty-greeting">{{ greeting }}</p>
      <div class="ai-quick-actions">
        <el-button
          v-for="action in quickActions"
          :key="action.text"
          size="small"
          round
          @click="$emit('quick-message', action.message)"
        >{{ action.text }}</el-button>
      </div>
    </div>

    <!-- 按轮次渲染消息 -->
    <template v-else>
      <div v-for="(round, rIdx) in rounds" :key="rIdx" class="ai-round">
        <!-- 用户消息 -->
        <MessageItem :msg="round.userMsg" />

        <!-- AI 回复消息 -->
        <MessageItem
          v-for="(reply, rpIdx) in round.replies"
          :key="rpIdx"
          :msg="reply"
          :is-final-reply="reply.role === 'assistant' && reply.isFinal"
          :is-intermediate-reply="reply.role === 'assistant' && !reply.isFinal"
        />

        <!-- 轮次底部栏：状态 + 复制 -->
        <div v-if="round.replies.length > 0" class="ai-round-footer">
          <span class="ai-round-status" :class="getStatusClass(round)">
            <el-icon :size="12">
              <CircleCheckFilled v-if="round.status === 'completed'" />
              <WarningFilled v-else-if="round.status === 'stopped'" />
              <CircleCloseFilled v-else-if="round.status === 'error'" />
              <Loading v-else class="is-spinning" />
            </el-icon>
            {{ getStatusText(round) }}
          </span>
          <span class="ai-round-copy" @click="copyRound(round)">
            <el-icon :size="12"><CopyDocument /></el-icon>
            复制本轮
          </span>
        </div>
      </div>

      <!-- Typing indicator -->
      <div v-if="loading && isLastAssistantEmpty" class="ai-message ai-message-assistant">
        <div class="ai-message-avatar">
          <el-icon :size="16"><Monitor /></el-icon>
        </div>
        <div class="ai-message-content">
          <div class="ai-typing">
            <span></span><span></span><span></span>
          </div>
        </div>
      </div>
    </template>
  </el-scrollbar>
</template>

<script setup>
import { ref, computed, nextTick, watch } from "vue";
import {
  ChatDotRound, Monitor, CircleCheckFilled, WarningFilled,
  CircleCloseFilled, Loading, CopyDocument,
} from "@element-plus/icons-vue";
import { ElMessage } from "element-plus";
import MessageItem from "./MessageItem.vue";

const props = defineProps({
  rounds: { type: Array, default: () => [] },
  loading: { type: Boolean, default: false },
  greeting: { type: String, default: "" },
  quickActions: { type: Array, default: () => [] },
});

defineEmits(["quick-message"]);

const scrollbarRef = ref(null);

// 判断是否需要显示 typing indicator
const isLastAssistantEmpty = computed(() => {
  if (!props.loading) return false;
  const lastRound = props.rounds[props.rounds.length - 1];
  if (!lastRound) return true;
  const replies = lastRound.replies;
  if (replies.length === 0) return true;
  const lastReply = replies[replies.length - 1];
  if (lastReply.role === "assistant") return !lastReply.content;
  // 最后一条是 thinking/tool 时，也显示 typing
  return true;
});

// 状态样式
function getStatusClass(round) {
  if (round.status === "completed") return "is-completed";
  if (round.status === "stopped") return "is-stopped";
  if (round.status === "error") return "is-error";
  return "is-streaming";
}

// 状态文字
function getStatusText(round) {
  if (round.status === "completed") return "已完成";
  if (round.status === "stopped") return "已终止";
  if (round.status === "error") return "出错";
  return "回复中...";
}

// 复制本轮对话
function copyRound(round) {
  const lines = [];
  lines.push(`👤 用户：`);
  lines.push(round.userMsg.content || "");
  lines.push("");

  for (const reply of round.replies) {
    if (reply.role === "assistant" && reply.content) {
      lines.push(`🤖 AI：`);
      lines.push(reply.content);
      lines.push("");
    } else if (reply.role === "tool") {
      lines.push(`🔧 工具调用：${reply.toolName || "工具"}`);
      if (reply.toolArgs) {
        try {
          lines.push(`参数：${JSON.stringify(reply.toolArgs, null, 2)}`);
        } catch {
          lines.push(`参数：${String(reply.toolArgs)}`);
        }
      }
      if (reply.toolResult) {
        try {
          const resultStr = JSON.stringify(reply.toolResult, null, 2);
          const preview = resultStr.length > 500 ? resultStr.substring(0, 500) + "..." : resultStr;
          lines.push(`结果：${preview}`);
        } catch {
          lines.push(`结果：${String(reply.toolResult).substring(0, 500)}`);
        }
      }
      lines.push("");
    } else if (reply.role === "thinking" && reply.content) {
      lines.push(`💭 思考过程：`);
      lines.push(reply.content);
      lines.push("");
    } else if (reply.role === "plan") {
      lines.push(`📋 执行计划：`);
      if (reply.planReason) lines.push(`原因：${reply.planReason}`);
      if (reply.planSteps) {
        for (const step of reply.planSteps) {
          lines.push(`  ${step.step || ""}. ${step.description || ""}（${step.action || ""}）`);
        }
      }
      lines.push("");
    }
  }

  const text = lines.join("\n").trim();
  navigator.clipboard.writeText(text).then(() => {
    ElMessage.success("已复制本轮对话");
  }).catch(() => {
    ElMessage.error("复制失败");
  });
}

function scrollToBottom() {
  if (scrollbarRef.value) {
    scrollbarRef.value.setScrollTop(999999);
  }
}

// 轮次变化时自动滚动
watch(
  () => props.rounds.length,
  () => nextTick(scrollToBottom)
);

// 消息内容变化时自动滚动
watch(
  () => {
    const lastRound = props.rounds[props.rounds.length - 1];
    if (!lastRound) return "";
    const replies = lastRound.replies;
    return replies.length > 0 ? replies[replies.length - 1]?.content : "";
  },
  () => nextTick(scrollToBottom)
);

defineExpose({ scrollToBottom, scrollbarRef });
</script>

<style lang="scss" scoped>
.ai-message-list {
  flex: 1;
  padding: 12px 16px;
  overflow: hidden;
}

.ai-empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: var(--el-text-color-secondary);
  text-align: center;
  padding: 40px 20px;
}

.ai-empty-icon {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  background: var(--el-fill-color-light, #f0f2f5);
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 16px;
}

.ai-empty-greeting {
  margin: 0 0 20px;
  font-size: 14px;
  line-height: 1.6;
  max-width: 360px;
}

.ai-quick-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  justify-content: center;
}

.ai-round {
  margin-bottom: 8px;
}

// 轮次底部栏
.ai-round-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 4px 12px 4px 36px;
  margin-bottom: 12px;
}

.ai-round-status {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  font-weight: 500;

  &.is-completed {
    color: #67c23a;
  }
  &.is-stopped {
    color: #e6a23c;
  }
  &.is-error {
    color: #f56c6c;
  }
  &.is-streaming {
    color: var(--el-color-primary, #409eff);
  }
}

.is-spinning {
  animation: rotating 1.5s linear infinite;
}

.ai-round-copy {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: var(--el-text-color-secondary);
  cursor: pointer;
  padding: 2px 8px;
  border-radius: 4px;
  transition: all 0.2s;

  &:hover {
    background: var(--el-fill-color, #ebeef5);
    color: var(--el-color-primary, #409eff);
  }
}

// Typing indicator
.ai-message {
  display: flex;
  margin-bottom: 16px;
  gap: 8px;
}

.ai-message-assistant {
  .ai-message-avatar {
    width: 28px;
    height: 28px;
    border-radius: 50%;
    background: var(--el-fill-color-light, #f0f2f5);
    color: var(--el-color-primary, #409eff);
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
  }

  .ai-message-content {
    display: flex;
    flex-direction: column;
  }
}

.ai-typing {
  display: flex;
  gap: 4px;
  padding: 10px 14px;
  background: var(--el-fill-color-light, #f0f2f5);
  border-radius: 12px 12px 12px 2px;

  span {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: var(--el-text-color-placeholder, #c0c4cc);
    animation: ai-typing-bounce 1.4s infinite ease-in-out both;

    &:nth-child(1) { animation-delay: -0.32s; }
    &:nth-child(2) { animation-delay: -0.16s; }
  }
}

@keyframes ai-typing-bounce {
  0%, 80%, 100% { transform: scale(0); }
  40% { transform: scale(1); }
}

@keyframes rotating {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}
</style>
