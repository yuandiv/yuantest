<template>
  <div
    :class="className"
    :style="{ height: height, width: width }"
    ref="chartContainer"
  />
</template>

<script setup>
import * as echarts from "echarts";

// 使用 defineProps 定义 props
const props = defineProps({
  className: {
    type: String,
    default: "chart",
  },
  width: {
    type: String,
    default: "100%",
  },
  height: {
    type: String,
    default: "300px",
  },
});

const chartContainer = ref(null);
let chartInstance = null;

// 初始化图表的函数
function initChart() {
  if (chartContainer.value) {
    chartInstance = echarts.init(chartContainer.value, "macarons");

    chartInstance.setOption({
      tooltip: {
        trigger: "item",
        formatter: "{a} <br/>{b} : {c} ({d}%)",
      },
      legend: {
        left: "center",
        bottom: "10",
        data: ["L1", "L2", "L3", "L4", "L5"],
      },
      series: [
        {
          name: "用例分布",
          type: "pie",
          roseType: "radius",
          radius: [15, 95],
          center: ["50%", "38%"],
          data: [
            { value: 320, name: "L1" },
            { value: 240, name: "L2" },
            { value: 149, name: "L3" },
            { value: 100, name: "L4" },
            { value: 59, name: "L5" },
          ],
          animationEasing: "cubicInOut",
          animationDuration: 2600,
        },
      ],
    });
  }
}

// 组件挂载时初始化图表
onMounted(() => {
  initChart();
});

// 组件销毁前清理资源
onBeforeUnmount(() => {
  if (chartInstance) {
    chartInstance.dispose();
    chartInstance = null;
  }
});
</script>
