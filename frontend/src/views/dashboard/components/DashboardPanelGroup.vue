<template>
  <div class="dashboard-panel-group">
    <!-- 欢迎区域 -->
    <div class="welcome-section">
      <div class="welcome-avatar">
        <svg-icon icon-class="user" class-name="avatar-icon" />
      </div>
      <div class="welcome-content">
        <div class="welcome-title">{{ greeting }}</div>
        <div class="welcome-subtitle">{{ currentDate }} {{ currentWeek }}</div>
      </div>
    </div>

    <!-- 统计卡片 -->
    <div class="stats-grid">
      <div
        v-for="item in statsItems"
        :key="item.key"
        class="stat-card"
        :class="{ 'stat-card--active': activeType === item.key }"
        @click="handleTimedChartData(item.key)"
      >
        <div class="stat-card__header">
          <div class="stat-card__icon" :class="`stat-card__icon--${item.key}`">
            <svg-icon :icon-class="item.icon" class-name="icon" />
          </div>
          <span class="stat-card__label">{{ item.label }}</span>
        </div>
        <div class="stat-card__value">
          <count-to
            :start-val="0"
            :end-val="item.value"
            :duration="2000"
            :decimals="0"
          />
        </div>
        <div class="stat-card__trend">
          <span class="trend-badge">实时</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup name="DashboardPanelGroup">
import CountTo from '@/components/YCountTo'

const emit = defineEmits(["handleTimedChartData"]);
const props = defineProps({
  data: {
    type: Object,
    default: () => ({}),
  },
});

const activeType = ref('requirement');

const statsItems = computed(() => [
  { key: 'product',     label: '产品', value: props.data.product_count || 0, icon: 'dashboard'   },
  { key: 'requirement', label: '需求', value: props.data.requirement    || 0, icon: 'requirement' },
  { key: 'module',      label: '模块', value: props.data.module         || 0, icon: 'module'      },
  { key: 'version',     label: '版本', value: props.data.version        || 0, icon: 'version'     },
  { key: 'job',         label: '任务', value: props.data.job            || 0, icon: 'job'         },
  { key: 'testdesign',  label: '设计', value: props.data.testdesign     || 0, icon: 'testdesign'  },
  { key: 'testcase',    label: '用例', value: props.data.testcase       || 0, icon: 'testcase'    },
  { key: 'bug',         label: '缺陷', value: props.data.bug            || 0, icon: 'bug'         },
]);

const greeting = computed(() => {
  const hour = new Date().getHours();
  if (hour < 6) return '夜深了';
  if (hour < 9) return '早上好';
  if (hour < 12) return '上午好';
  if (hour < 14) return '中午好';
  if (hour < 17) return '下午好';
  if (hour < 19) return '傍晚好';
  if (hour < 22) return '晚上好';
  return '夜深了';
});

const currentDate = computed(() => {
  const now = new Date();
  const month = now.getMonth() + 1;
  const day = now.getDate();
  return `${month}月${day}日`;
});

const currentWeek = computed(() => {
  const weeks = ['周日', '周一', '周二', '周三', '周四', '周五', '周六'];
  return weeks[new Date().getDay()];
});

function handleTimedChartData(type) {
  activeType.value = type;
  emit("handleTimedChartData", type);
}
</script>

<style lang="scss" scoped>
.dashboard-panel-group {
  margin-bottom: 24px;
}

// ========== 欢迎区域 ==========
.welcome-section {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 24px;
  margin-bottom: 24px;
  background: var(--welcome-bg, var(--el-color-primary-light-9));
  border-radius: var(--art-radius-xl);
  border: 1px solid var(--art-card-border);
  transition: all var(--art-duration-slow);
}

.welcome-avatar {
  width: 56px;
  height: 56px;
  border-radius: var(--art-radius-lg);
  background: var(--el-color-primary);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;

  .avatar-icon {
    width: 28px;
    height: 28px;
  }
}

.welcome-title {
  font-size: 20px;
  font-weight: 600;
  color: var(--el-text-color-primary);
  margin-bottom: 4px;
}

.welcome-subtitle {
  font-size: 14px;
  color: var(--el-text-color-regular);
}

// ========== 暗色模式覆盖（scoped 内通过 :global 引用祖先选择器） ==========
:global(html.dark) {
  .welcome-section {
    // 暗色模式下使用主色 14% 透明叠加，避免浅紫蓝突兀
    --welcome-bg: rgba(64, 158, 255, 0.14);
  }
}

// ========== 统计卡片网格 ==========
.stats-grid {
  display: grid;
  grid-template-columns: repeat(8, 1fr);
  gap: 16px;

  @media (max-width: 1500px) {
    grid-template-columns: repeat(4, 1fr);
  }

  @media (max-width: 900px) {
    grid-template-columns: repeat(3, 1fr);
  }

  @media (max-width: 600px) {
    grid-template-columns: repeat(2, 1fr);
  }
}

.stat-card {
  background: var(--default-box-color);
  border-radius: var(--art-radius-xl);
  padding: 20px;
  cursor: pointer;
  position: relative;
  transition: all var(--art-duration-slow);
  border: 1px solid var(--art-card-border);
  box-shadow: var(--art-shadow-md);

  &:hover {
    transform: translateY(-4px);
    box-shadow: var(--art-shadow-lg);
  }

  &--active {
    border-color: var(--el-color-primary);
    box-shadow: 0 8px 24px rgba(64, 158, 255, 0.15);
  }
}

.stat-card__header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 16px;
}

.stat-card__icon {
  width: 40px;
  height: 40px;
  border-radius: var(--art-radius-lg);
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--el-color-primary-light-9);
  color: var(--el-color-primary);

  .icon {
    width: 20px;
    height: 20px;
  }

  // 分类色彩（克制风格）
  &--product     { background: var(--el-color-primary-light-9);  color: var(--el-color-primary); }
  &--requirement { background: var(--el-color-danger-light-9);   color: var(--el-color-danger); }
  &--module      { background: var(--el-color-info-light-9);     color: var(--el-color-info); }
  &--version     { background: var(--el-color-success-light-9);  color: var(--el-color-success); }
  &--job         { background: var(--el-color-warning-light-9);  color: var(--el-color-warning); }
  &--testdesign  { background: #e6f7ff;                          color: #1890ff; }
  &--testcase    { background: #f4eafe;                          color: #7c3aed; }
  &--bug         { background: #fff0f0;                          color: #d4380d; }
}

.stat-card__label {
  font-size: 14px;
  color: var(--el-text-color-regular);
  font-weight: 500;
}

.stat-card__value {
  font-size: 28px;
  font-weight: 700;
  color: var(--el-text-color-primary);
  line-height: 1;
}

.stat-card__trend {
  margin-top: 12px;
}

.trend-badge {
  display: inline-flex;
  padding: 4px 8px;
  background: var(--el-color-primary-light-9);
  border-radius: var(--art-radius-sm);
  font-size: 12px;
  color: var(--el-color-primary);
}
</style>
