<template>
    <y-dialog @open="open" width="1000px" append-to-body>
        <div ref="cases" :class="className" :style="{ height: height, width: width }"></div>
    </y-dialog>
</template>

<script setup name="Statistic">
import * as echarts from 'echarts';
import { getExecutionJobResults } from "@/api/tms/job/execution";

const { proxy } = getCurrentInstance();

const casesData = ref([])

const props = defineProps({
    id: { type: String, default: "" },
    className: {
        type: String,
        default: 'chart'
    },
    width: {
        type: String,
        default: '100%'
    },
    height: {
        type: String,
        default: '300px'
    }
});

/** 打开对话框事件 */
function open() {
    getExecutionJobResults(props.id).then((res) => {
        casesData.value = res.data;
        console.log(casesData.value);
    });
    initChart();
}

function initChart() {
    var chart = echarts.init(proxy.$refs.cases)
    chart.setOption({
        tooltip: {
            trigger: 'axis',
            axisPointer: {
                type: 'shadow'
            }
        },
        legend: {},
        toolbox: {
            show: true,
            feature: {
                mark: { show: true },
                dataView: { show: true, readOnly: false },
                magicType: { show: true, type: ['line', 'bar'] },
                restore: { show: true },
                saveAsImage: { show: true }
            }
        },
        grid: {
            left: '3%',
            right: '4%',
            bottom: '3%',
            containLabel: true
        },
        xAxis: [
            {
                type: 'category',
                data: ['test1', 'test2', 'test3', 'test4', 'test5', 'test6', 'test7']
            }
        ],
        yAxis: [
            {
                type: 'value'
            }
        ],
        series: [
            {
                name: '成功',
                type: 'bar',
                stack: 'Ad',
                emphasis: {
                    focus: 'series'
                },
                data: [120, 132, 101, 134, 90, 230, 210]
            },
            {
                name: '失败',
                type: 'bar',
                stack: 'Ad',
                emphasis: {
                    focus: 'series'
                },
                data: [220, 182, 191, 234, 290, 330, 310]
            },
            {
                name: '阻塞',
                type: 'bar',
                stack: 'Ad',
                emphasis: {
                    focus: 'series'
                },
                data: [150, 232, 201, 154, 190, 330, 410]
            }
        ]
    })
};
</script>