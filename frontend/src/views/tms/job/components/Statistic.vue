<template>
    <y-dialog @open="open" width="1000px" append-to-body>
        <div ref="cases" :class="className" :style="{ height: height, width: width }"></div>
    </y-dialog>
</template>

<script setup name="Statistic">
import * as echarts from 'echarts';
import { getExecutionJobStatistic } from "@/api/tms/jobexecution";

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
    getExecutionJobStatistic(props.id).then((res) => {
        casesData.value = res.data;
    }).then(() => {
        initChart();
    });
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
                data: casesData.value['testcase'],
                axisLabel: {
                    show: false
                }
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
                data: casesData.value['pass'],
                itemStyle: {
                    color: 'green'
                }
            },
            {
                name: '失败',
                type: 'bar',
                stack: 'Ad',
                emphasis: {
                    focus: 'series'
                },
                data: casesData.value['fail'],
                itemStyle: {
                    color: 'red'
                }
            },
            {
                name: '阻塞',
                type: 'bar',
                stack: 'Ad',
                emphasis: {
                    focus: 'series'
                },
                data: casesData.value['block'],
                itemStyle: {
                    color: 'orange'
                }
            }
        ]
    })
};
</script>