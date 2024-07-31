<template>
  <div
    :class="className"
    :style="{ height: height, width: width }"
    ref="chartContainer"
  />
</template>

<script setup>
import * as echarts from "echarts";

const animationDuration = 6000;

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
  counts: {
    type: Object,
    default: {},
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
        axisPointer: {
          type: "shadow",
        },
      },
      grid: {
        top: 10,
        left: "2%",
        right: "2%",
        bottom: "3%",
        containLabel: true,
      },
      xAxis: [
        {
          type: "category",
          data: Object.keys(props.counts),
          axisTick: {
            alignWithLabel: true,
          },
        },
      ],
      yAxis: [
        {
          type: "value",
          axisTick: {
            show: false,
          },
        },
      ],
      series: [
        {
          name: "用例级别",
          type: "bar",
          stack: "vistors",
          barWidth: "60%",
          data: Object.values(props.counts),
          animationDuration,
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

defineExpose({
  initChart,
});
</script>
