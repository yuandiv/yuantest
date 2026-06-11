<template>
  <div class="dashboard-container">
    <!-- 统计面板组 -->
    <dashboard-panel-group
      @handleTimedChartData="handleTimedChartData"
      :data="panelData"
    />

    <!-- 快捷操作区域 -->
    <div class="quick-actions">
      <div
        v-for="action in quickActions"
        :key="action.key"
        class="quick-action-card"
        @click="handleQuickAction(action)"
      >
        <div class="quick-action-card__icon">
          <svg-icon :icon-class="action.icon" class-name="icon" />
        </div>
        <span class="quick-action-card__text">{{ action.label }}</span>
      </div>
    </div>

    <!-- 图表区域 -->
    <div class="charts-section">
      <!-- 主图表 -->
      <div class="chart-card chart-card--main">
        <div class="chart-card__header">
          <div class="chart-card__title-group">
            <span class="chart-card__title">趋势分析</span>
            <span class="chart-card__subtitle">数据变化趋势</span>
          </div>
          <el-radio-group v-model="chartType" size="small">
            <el-radio-button value="line">折线</el-radio-button>
            <el-radio-button value="bar">柱状</el-radio-button>
          </el-radio-group>
        </div>
        <line-chart :data="timedChartData" :type="chartType" />
      </div>

      <!-- 饼图区域 -->
      <div class="charts-row">
        <div class="chart-card chart-card--pie">
          <div class="chart-card__header">
            <div class="chart-card__title-group">
              <span class="chart-card__title">需求状态</span>
              <span class="chart-card__subtitle">需求分布情况</span>
            </div>
          </div>
          <y-basic-pie-chart :data="form.reqs_status" title="" />
        </div>
        <div class="chart-card chart-card--pie">
          <div class="chart-card__header">
            <div class="chart-card__title-group">
              <span class="chart-card__title">用例状态</span>
              <span class="chart-card__subtitle">用例分布情况</span>
            </div>
          </div>
          <y-basic-pie-chart :data="form.cases_status" title="" />
        </div>
        <div class="chart-card chart-card--pie">
          <div class="chart-card__header">
            <div class="chart-card__title-group">
              <span class="chart-card__title">缺陷状态</span>
              <span class="chart-card__subtitle">缺陷分布情况</span>
            </div>
          </div>
          <y-basic-pie-chart :data="form.bugs_status" title="" />
        </div>
      </div>
    </div>
  </div>
</template>

<script setup name="Index">
import { getDashboardStatistics } from "@/api/sys/dashboard";
import DashboardPanelGroup from "./components/DashboardPanelGroup";
import LineChart from "@/views/pms/product/components/Summary/components/LineChart";

const router = useRouter();
const timedChartData = ref([]);
const chartType = ref("line");

const data = reactive({
  form: {
    product_count: 0,
    total_counts: {
      requirement: 0,
      module: 0,
      version: 0,
      job: 0,
      testcase: 0,
      bug: 0,
      testdesign: 0,
    },
    timed_counts: {},
    reqs_status: [],
    cases_status: [],
    bugs_status: [],
  },
});

const { form } = toRefs(data);

const panelData = computed(() => ({
  product_count: form.value.product_count,
  ...form.value.total_counts,
}));

const quickActions = [
  { key: "product", label: "新建产品", icon: "product", path: "/pms/product" },
  {
    key: "requirement",
    label: "新建需求",
    icon: "requirement",
    path: "/pms/requirement",
  },
  {
    key: "testcase",
    label: "新建用例",
    icon: "testcase",
    path: "/tms/testcase",
  },
  {
    key: "testplan",
    label: "新建计划",
    icon: "testplan",
    path: "/tms/testplan",
  },
  { key: "bug", label: "新建缺陷", icon: "bug", path: "/tms/bug" },
  { key: "job", label: "新建任务", icon: "job", path: "/tms/job" },
];

const handleTimedChartData = (type) => {
  if (type === "product") {
    timedChartData.value = [];
    return;
  }
  timedChartData.value = form.value.timed_counts[type] || [];
};

const handleQuickAction = (action) => {
  router.push(action.path);
};

const getInfo = async () => {
  try {
    const response = await getDashboardStatistics();
    form.value = response.data;
    timedChartData.value = form.value.timed_counts.requirement || [];
  } catch (error) {
    console.error("获取仪表盘数据失败:", error);
  }
};

onMounted(getInfo);
</script>

<style scoped lang="scss">
.dashboard-container {
  padding: 24px;
  background: var(--default-bg-color);
  min-height: calc(100vh - 84px);
}

// ========== 快捷操作区域 ==========
.quick-actions {
  display: grid;
  grid-template-columns: repeat(6, 1fr);
  gap: 16px;
  margin-bottom: 24px;

  @media (max-width: 1200px) {
    grid-template-columns: repeat(4, 1fr);
  }

  @media (max-width: 800px) {
    grid-template-columns: repeat(3, 1fr);
  }

  @media (max-width: 500px) {
    grid-template-columns: repeat(2, 1fr);
  }
}

.quick-action-card {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
  padding: 20px 16px;
  background: var(--default-box-color);
  border-radius: var(--art-radius-xl);
  cursor: pointer;
  transition: all var(--art-duration-slow);
  border: 1px solid var(--art-card-border);
  box-shadow: var(--art-shadow-md);

  &:hover {
    transform: translateY(-4px);
    box-shadow: var(--art-shadow-lg);
    border-color: var(--el-color-primary);

    .quick-action-card__icon {
      background: var(--el-color-primary);
      color: #fff;
    }
  }
}

.quick-action-card__icon {
  width: 48px;
  height: 48px;
  border-radius: var(--art-radius-lg);
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--el-color-primary-light-9);
  color: var(--el-color-primary);
  transition: all var(--art-duration-slow);

  .icon {
    width: 24px;
    height: 24px;
  }
}

.quick-action-card__text {
  font-size: 14px;
  color: var(--el-text-color-primary);
  font-weight: 500;
}

// ========== 图表区域 ==========
.charts-section {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.charts-row {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 16px;

  @media (max-width: 1200px) {
    grid-template-columns: repeat(2, 1fr);
  }

  @media (max-width: 800px) {
    grid-template-columns: 1fr;
  }
}

.chart-card {
  background: var(--default-box-color);
  border-radius: var(--art-radius-xl);
  border: 1px solid var(--art-card-border);
  box-shadow: var(--art-shadow-md);
  overflow: hidden;

  &--pie {
    .y-basic-pie-chart {
      height: 280px;
    }
  }
}

.chart-card__header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px 24px;
  border-bottom: 1px solid var(--art-card-border);
}

.chart-card__title-group {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.chart-card__title {
  font-size: 16px;
  font-weight: 600;
  color: var(--el-text-color-primary);
}

.chart-card__subtitle {
  font-size: 13px;
  color: var(--el-text-color-regular);
}
</style>
