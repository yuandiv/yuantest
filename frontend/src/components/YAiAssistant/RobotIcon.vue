<template>
  <el-icon :size="36">
    <svg
      viewBox="0 0 1024 1024"
      xmlns="http://www.w3.org/2000/svg"
      :class="['robot-icon', actionClass]"
    >
      <!-- 基础机器人部件（始终显示） -->
      <g class="robot-base">
        <!-- 机器人头部背景 -->
        <path
          d="M512 96c-176.7 0-320 143.3-320 320v192c0 35.3 28.7 64 64 64h512c35.3 0 64-28.7 64-64V416c0-176.7-143.3-320-320-320z"
          fill="currentColor"
          opacity="0.15"
        />
        <!-- 机器人头部主体 -->
        <path
          d="M512 128c-158.8 0-288 129.2-288 288v192c0 17.7 14.3 32 32 32h512c17.7 0 32-14.3 32-32V416c0-158.8-129.2-288-288-288zm-96 384c-35.3 0-64-28.7-64-64s28.7-64 64-64 64 28.7 64 64-28.7 64-64 64zm192 0c-35.3 0-64-28.7-64-64s28.7-64 64-64 64 28.7 64 64-28.7 64-64 64z"
          fill="currentColor"
        />
        <!-- 天线 -->
        <path
          d="M512 64v64"
          stroke="currentColor"
          stroke-width="32"
          stroke-linecap="round"
        />
        <circle cx="512" cy="48" r="24" fill="currentColor" />
        <!-- 嘴巴 -->
        <rect x="384" y="576" width="256" height="32" rx="16" fill="currentColor" opacity="0.8" />
        <!-- 耳朵/装饰 -->
        <rect x="192" y="352" width="32" height="96" rx="8" fill="currentColor" opacity="0.6" />
        <rect x="800" y="352" width="32" height="96" rx="8" fill="currentColor" opacity="0.6" />
      </g>

      <!-- 身体部件（根据动作调整） -->
      <g class="robot-body" :style="{ transform: currentBodyTransform }">
        <!-- 手臂（修复：更短，留出空间给手） -->
        <rect x="120" y="400" width="60" height="160" rx="15" fill="currentColor" opacity="0.8" />
        <!-- 手（修复：更大，位置更靠下，明显在手臂外部） -->
        <circle cx="150" cy="620" r="40" fill="currentColor" opacity="0.85" />
        <rect x="844" y="400" width="60" height="160" rx="15" fill="currentColor" opacity="0.8" />
        <circle cx="874" cy="620" r="40" fill="currentColor" opacity="0.85" />

        <!-- 腿（修复：更短，留出空间给脚） -->
        <rect x="380" y="680" width="80" height="150" rx="15" fill="currentColor" opacity="0.8" />
        <!-- 脚/鞋子（修复：更大，位置更靠下，完全在腿外部） -->
        <ellipse cx="420" cy="880" rx="55" ry="30" fill="currentColor" opacity="0.9" />
        <rect x="560" y="680" width="80" height="150" rx="15" fill="currentColor" opacity="0.8" />
        <ellipse cx="600" cy="880" rx="55" ry="30" fill="currentColor" opacity="0.9" />
      </g>

      <!-- 动态元素（使用v-if控制显示，替代v-html） -->
      <g class="robot-action-elements">
        <!-- 滑板元素 -->
        <template v-if="action === 'skateboard'">
          <rect x="280" y="850" width="320" height="28" rx="14" fill="currentColor" opacity="0.75" class="skateboard-board"/>
          <circle cx="330" cy="895" r="22" fill="currentColor" opacity="0.65" class="skateboard-wheel"/>
          <circle cx="550" cy="895" r="22" fill="currentColor" opacity="0.65" class="skateboard-wheel"/>
        </template>

        <!-- 跳绳元素 -->
        <template v-if="action === 'jumpRope'">
          <path d="M 130 620 Q 512 180 894 620" stroke="currentColor" stroke-width="12" fill="none" opacity="0.65" class="jump-rope-string"/>
          <rect x="110" y="600" width="40" height="50" rx="10" fill="currentColor" opacity="0.75" class="jump-rope-handle"/>
          <rect x="874" y="600" width="40" height="50" rx="10" fill="currentColor" opacity="0.75" class="jump-rope-handle"/>
        </template>

        <!-- 看书元素 -->
        <template v-if="action === 'reading'">
          <rect x="320" y="540" width="150" height="180" rx="5" fill="currentColor" opacity="0.65" class="book-left"/>
          <rect x="470" y="540" width="150" height="180" rx="5" fill="currentColor" opacity="0.65" class="book-right"/>
          <!-- 书页线条 -->
          <line x1="330" y1="560" x2="460" y2="560" stroke="currentColor" stroke-width="2" opacity="0.4"/>
          <line x1="330" y1="580" x2="460" y2="580" stroke="currentColor" stroke-width="2" opacity="0.4"/>
          <line x1="330" y1="600" x2="460" y2="600" stroke="currentColor" stroke-width="2" opacity="0.4"/>
          <line x1="330" y1="620" x2="460" y2="620" stroke="currentColor" stroke-width="2" opacity="0.4"/>
          <line x1="480" y1="560" x2="610" y2="560" stroke="currentColor" stroke-width="2" opacity="0.4"/>
          <line x1="480" y1="580" x2="610" y2="580" stroke="currentColor" stroke-width="2" opacity="0.4"/>
          <line x1="480" y1="600" x2="610" y2="600" stroke="currentColor" stroke-width="2" opacity="0.4"/>
          <line x1="480" y1="620" x2="610" y2="620" stroke="currentColor" stroke-width="2" opacity="0.4"/>
        </template>
      </g>
    </svg>
  </el-icon>
</template>

<script setup>
import { computed } from 'vue';

const props = defineProps({
  action: {
    type: String,
    default: 'idle',
  },
});

// 动作类名
const actionClass = computed(() => `robot-${props.action}`);

// 身体部位的位置调整
const currentBodyTransform = computed(() => {
  const transforms = {
    'skateboard': 'translateY(-30px) rotate(-15deg)',
    'running': 'rotate(5deg)',
    'reading': 'rotate(-5deg)',
    'jumpRope': 'translateY(0)',
  };
  return transforms[props.action] || '';
});
</script>