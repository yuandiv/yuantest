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
          <raddar-chart />
        </div>
      </el-col>
      <el-col :xs="24" :sm="24" :lg="8">
        <div class="chart-wrapper">
          <pie-chart />
        </div>
      </el-col>
      <el-col :xs="24" :sm="24" :lg="8">
        <div class="chart-wrapper">
          <bar-chart />
        </div>
      </el-col>
    </el-row>
  </div>
</template>

<script setup name="Summary">
import PanelGroup from "./components/PanelGroup";
import LineChart from "./components/LineChart";
import RaddarChart from "./components/RaddarChart";
import PieChart from "./components/PieChart";
import BarChart from "./components/BarChart";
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
      })
    );
    activeLineChartData.value = lineChartDataMaps.requirement; // Set initial chart data
  } catch (error) {
    console.error("Failed to fetch data:", error);
  }
});
</script>

<style lang="scss" scoped>
.summary-container {
  // position: relative;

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
