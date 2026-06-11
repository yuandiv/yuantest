<template>
  <div
    ref="chartContainer"
    :class="className"
    :style="{ height: height, width: width }"
  ></div>
</template>

<script setup>
import * as echarts from "echarts";
import { getLightColor, getDarkColor } from "@/utils/theme";

const { proxy } = getCurrentInstance();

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
  autoResize: {
    type: Boolean,
    default: true,
  },
  data: {
    type: Array,
    required: true,
  },
  type: {
    type: String,
    default: "line",
  },
});

const chartRef = ref(null);

// 读取当前主题色（Element Plus 变量或回退默认）
function getThemeColor() {
  const color = getComputedStyle(document.documentElement)
    .getPropertyValue("--el-color-primary")
    .trim();
  return color || "#409EFF";
}

onMounted(() => {
  initChart();
  if (props.autoResize) {
    window.addEventListener("resize", resizeChart);
  }
});

onBeforeUnmount(() => {
  if (props.autoResize && chartRef.value) {
    window.removeEventListener("resize", resizeChart);
  }
  disposeChart();
});

watch(
  () => props.data,
  (newVal) => {
    if (chartRef.value) {
      updateChartData(newVal);
    }
  },
  { deep: true }
);

watch(
  () => props.type,
  () => {
    if (chartRef.value && props.data) {
      updateChartData(props.data);
    }
  }
);

function initChart() {
  if (proxy.$refs.chartContainer) {
    chartRef.value = echarts.init(proxy.$refs.chartContainer);
    updateChartData(props.data);
  }
}

function updateChartData(data) {
  setOptions(processChartData(data));
}

function processChartData(data) {
  let result = { name: [], value: [] };

  if (!data || !Array.isArray(data) || data.length === 0) {
    return result;
  }

  data.forEach((item) => {
    result.name.push(item.name);
    result.value.push(item.value);
  });

  let sortedIndices = result.name
    .map((item, index) => ({ item, index }))
    .sort((a, b) => new Date(a.item) - new Date(b.item))
    .map((data) => data.index);

  let sortedCreateTime = sortedIndices.map((index) => result.name[index]);
  let sortedCount = sortedIndices.map((index) => result.value[index]);

  return { name: sortedCreateTime, value: sortedCount };
}

function setOptions(data) {
  if (!chartRef.value) return;

  const isLine = props.type === 'line';
  const primary = getThemeColor();
  // 派生深浅色
  const lightTop = getLightColor(primary, 0.2);
  const lightBottom = getLightColor(primary, 0.9);
  const darkLine = getDarkColor(primary, 0.1);
  const axisColor = getComputedStyle(document.documentElement)
    .getPropertyValue("--art-gray-200").trim() || "rgba(0, 0, 0, 0.04)";
  const textColor = getComputedStyle(document.documentElement)
    .getPropertyValue("--art-gray-500").trim() || "#6b7280";
  const axisLineColor = getComputedStyle(document.documentElement)
    .getPropertyValue("--art-gray-200").trim() || "rgba(0, 0, 0, 0.08)";

  chartRef.value.setOption({
    grid: {
      left: 40,
      right: 20,
      bottom: 30,
      top: 20,
      containLabel: true,
    },
    tooltip: {
      trigger: "axis",
      backgroundColor: 'rgba(255, 255, 255, 0.95)',
      borderColor: 'rgba(0, 0, 0, 0.05)',
      borderWidth: 1,
      padding: [12, 16],
      textStyle: { color: '#1f2937', fontSize: 13 },
      axisPointer: {
        type: isLine ? "line" : "shadow",
        lineStyle: { color: primary, width: 1, type: 'dashed' },
        shadowStyle: { color: `${primary}1A` }, // 10% 透明度
      },
    },
    xAxis: {
      data: data.name,
      boundaryGap: !isLine,
      axisTick: { show: false },
      axisLine: { lineStyle: { color: axisLineColor } },
      axisLabel: { color: textColor, fontSize: 12 },
      type: "category",
    },
    yAxis: {
      axisTick: { show: false },
      axisLine: { show: false },
      axisLabel: { color: textColor, fontSize: 12 },
      splitLine: { lineStyle: { color: axisColor } },
      type: "value",
      interval: 1,
    },
    series: [
      {
        smooth: true,
        type: isLine ? "line" : "bar",
        barWidth: isLine ? undefined : 20,
        itemStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: primary },
            { offset: 1, color: lightTop },
          ]),
          borderRadius: isLine ? undefined : [6, 6, 0, 0],
        },
        lineStyle: { color: darkLine, width: 2.5 },
        areaStyle: isLine ? {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: `${primary}40` }, // 25%
            { offset: 1, color: `${primary}05` }, // ~2%
          ]),
        } : undefined,
        data: data.value,
        animationDuration: 1200,
        animationEasing: "cubicOut",
        symbol: 'circle',
        symbolSize: 6,
        showSymbol: false,
      },
    ],
  }, true);
}

function resizeChart() {
  if (chartRef.value) {
    chartRef.value.resize();
  }
}

function disposeChart() {
  if (chartRef.value) {
    chartRef.value.dispose();
    chartRef.value = null;
  }
}
</script>
