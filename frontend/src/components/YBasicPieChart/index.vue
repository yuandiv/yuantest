<template>
  <div
    :class="className"
    :style="{ height: height, width: width }"
    ref="chartContainer"
  />
</template>

<script setup>
import * as echarts from "echarts";
import { getLightColor, getDarkColor } from "@/utils/theme";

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
    default: "280px",
  },
  title: {
    type: String,
    default: "",
  },
  data: {
    type: Array,
    default: () => [],
  },
});

const chartContainer = ref(null);
let chartInstance = null;

// 语义化色板（基于 Element Plus 状态色）
const colorKeys = [
  ["--el-color-primary",  "primary"],
  ["--el-color-success",  "success"],
  ["--el-color-warning",  "warning"],
  ["--el-color-danger",   "danger"],
  ["--el-color-info",     "info"],
  ["--el-color-primary",  "primary2"],
];

function getVar(name) {
  return getComputedStyle(document.documentElement)
    .getPropertyValue(name)
    .trim();
}

function buildColorStops() {
  return colorKeys.map(([varName, alias]) => {
    const base = getVar(varName) || "#409EFF";
    // 主色保持原样，其余做派生
    if (alias === "primary" || alias === "primary2") {
      return { top: getLightColor(base, 0.15), bottom: getDarkColor(base, 0.05) };
    }
    return { top: getLightColor(base, 0.2), bottom: getDarkColor(base, 0.1) };
  });
}

function initChart() {
  if (chartContainer.value) {
    if (chartInstance) {
      chartInstance.dispose();
    }
    chartInstance = echarts.init(chartContainer.value);

    const colorStops = buildColorStops();
    const textColor = getVar("--art-gray-500") || "#6b7280";
    const boxColor = getVar("--default-box-color") || "#ffffff";

    chartInstance.setOption({
      tooltip: {
        trigger: "item",
        backgroundColor: 'rgba(255, 255, 255, 0.95)',
        borderColor: 'rgba(0, 0, 0, 0.05)',
        borderWidth: 1,
        padding: [12, 16],
        textStyle: { color: '#1f2937', fontSize: 13 },
        formatter: '{b}: {c} ({d}%)',
      },
      legend: {
        orient: 'horizontal',
        bottom: 0,
        left: 'center',
        itemWidth: 10,
        itemHeight: 10,
        itemGap: 16,
        textStyle: { color: textColor, fontSize: 12 },
      },
      series: [
        {
          type: "pie",
          radius: ["45%", "70%"],
          center: ['50%', '40%'],
          avoidLabelOverlap: true,
          itemStyle: {
            borderRadius: 6,
            borderColor: boxColor,
            borderWidth: 2,
          },
          label: { show: false },
          emphasis: {
            scale: true,
            scaleSize: 10,
            itemStyle: {
              shadowBlur: 16,
              shadowOffsetX: 0,
              shadowColor: 'rgba(0, 0, 0, 0.15)',
            },
          },
          labelLine: { show: false },
          data: props.data.map((item, index) => {
            const stops = colorStops[index % colorStops.length];
            return {
              ...item,
              itemStyle: {
                color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  { offset: 0, color: stops.top },
                  { offset: 1, color: stops.bottom },
                ]),
              },
            };
          }),
        },
      ],
    });

    window.addEventListener('resize', resizeChart);
  }
}

onMounted(() => {
  if (props.data && props.data.length > 0) {
    initChart();
  }
});

watch(
  () => props.data,
  (newVal, oldVal) => {
    if (newVal !== oldVal) {
      initChart();
    }
  },
  { deep: true }
);

function resizeChart() {
  if (chartInstance) {
    chartInstance.resize();
  }
}

onBeforeUnmount(() => {
  window.removeEventListener("resize", resizeChart);
  if (chartInstance) {
    chartInstance.dispose();
    chartInstance = null;
  }
});
</script>
