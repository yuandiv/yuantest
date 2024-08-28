<template>
  <div class="summary-container">
    <panel-group
      @handleSetLineChartData="handleSetLineChartData"
      :counts="counts"
    />
    <el-row style="background: #fff; padding: 16px 16px 0; margin-bottom: 32px">
      <line-chart :chart-data="activeLineChartData" />
    </el-row>

    <el-row :gutter="32">
      <el-col :xs="24" :sm="24" :lg="8">
        <div class="chart-wrapper">
          <y-basic-bar-chart
            ref="reqChartContainer"
            :data="reqCounts"
            tooltip="需求状态"
          />
        </div>
      </el-col>
      <el-col :xs="24" :sm="24" :lg="8">
        <div class="chart-wrapper">
          <y-basic-bar-chart
            ref="caseChartContainer"
            :data="caseCounts"
            tooltip="用例状态"
          />
        </div>
      </el-col>
      <el-col :xs="24" :sm="24" :lg="8">
        <div class="chart-wrapper">
          <y-basic-bar-chart
            ref="bugChartContainer"
            :data="bugCounts"
            tooltip="缺陷严重性"
          />
        </div>
      </el-col>
    </el-row>
  </div>
</template>

<script setup name="Summary">
const { proxy } = getCurrentInstance();
import PanelGroup from "./components/PanelGroup";
import LineChart from "./components/LineChart";
import { listRequirement } from "@/api/pms/requirement";
import { listModule } from "@/api/pms/module";
import { listVersion } from "@/api/pms/version";
import { listJob } from "@/api/tms/job";
import { listTestCase } from "@/api/tms/testcase";
import { listBug } from "@/api/tms/bug";
import { countDataByCreateTime } from "@/utils/base";

const props = defineProps({
  product: {
    type: String,
    default: null,
  },
});

const counts = reactive({
  requirement: 0,
  module: 0,
  version: 0,
  job: 0,
  testcase: 0,
  bug: 0,
});

const reqCounts = reactive({
  草稿: 0,
  评审中: 0,
  已激活: 0,
  已变更: 0,
  已关闭: 0,
});
const bugCounts = reactive({
  致命: 0,
  严重: 0,
  一般: 0,
  提示: 0,
});
const caseCounts = reactive({
  L1: 0,
  L2: 0,
  L3: 0,
  L4: 0,
  L5: 0,
});

// 状态描述映射
const reqStatusDescriptions = {
  draft: "草稿",
  reviewing: "评审中",
  activated: "已激活",
  changed: "已变更",
  closed: "已关闭",
};

// 状态描述映射
const caseLevelDescriptions = {
  0: "L1",
  1: "L2",
  2: "L3",
  3: "L4",
  4: "L5",
};

// 状态描述映射
const bugGravityDescriptions = {
  3: "致命",
  2: "严重",
  1: "一般",
  0: "提示",
};

const lineChartDataMaps = reactive({
  requirement: [],
  module: [],
  version: [],
  job: [],
  testcase: [],
  bug: [],
});

const activeLineChartData = ref([]);

const handleSetLineChartData = (type) => {
  activeLineChartData.value = lineChartDataMaps[type];
};

onMounted(async () => {
  try {
    const route = useRoute();
    const queryParams = { product: route.params.id };
    const dataFetchers = [
      { fetcher: () => listRequirement(queryParams), key: "requirement" },
      { fetcher: () => listModule(queryParams), key: "module" },
      { fetcher: () => listVersion(queryParams), key: "version" },
      { fetcher: () => listJob(queryParams), key: "job" },
      { fetcher: () => listTestCase(queryParams), key: "testcase" },
      { fetcher: () => listBug(queryParams), key: "bug" },
    ];

    await Promise.all(
      dataFetchers.map(async ({ fetcher, key }) => {
        const response = await fetcher();
        counts[key] = response.total;
        lineChartDataMaps[key] = countDataByCreateTime(response.data);
        if (key == "requirement") {
          // 遍历数据，增加需求状态的计数
          response.data.forEach((item) => {
            reqCounts[reqStatusDescriptions[item.status]]++;
          });
        }
        if (key == "testcase") {
          // 遍历数据，增加用例级别的计数
          response.data.forEach((item) => {
            caseCounts[caseLevelDescriptions[item.level]]++;
          });
        }
        if (key == "bug") {
          // 遍历数据，增加需缺陷严重性的计数
          response.data.forEach((item) => {
            bugCounts[bugGravityDescriptions[item.gravity]]++;
          });
        }
      })
    );
    activeLineChartData.value = lineChartDataMaps.requirement; // Set initial chart data
    proxy.$refs.reqChartContainer.initChart();
    proxy.$refs.caseChartContainer.initChart();
    proxy.$refs.bugChartContainer.initChart();
  } catch (error) {
    console.error("Failed to fetch data:", error);
  }
});
</script>

<style lang="scss" scoped>
.summary-container {
  .chart-wrapper {
    background: #fff;
    padding: 16px 16px 0;
    margin-bottom: 32px;
  }
}

@media (max-width: 1024px) {
  .chart-wrapper {
    padding: 8px;
  }
}
</style>
