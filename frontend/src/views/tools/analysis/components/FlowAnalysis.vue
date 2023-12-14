<template>
    <y-dialog @open="open" @close="close" @fullscreenChange="fullscreenChange" width="1000px" append-to-body>
        <div v-loading="loading">
            <el-row>
                <el-col :xs="24" :sm="24" :lg="24">
                    <div ref="timeFlowContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
                </el-col>
            </el-row>
            <el-row>
                <el-col :xs="24" :sm="24" :lg="12">
                    <div ref="flowDistributeContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
                </el-col>
                <el-col :xs="24" :sm="24" :lg="12">
                    <div ref="flowRankContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
                </el-col>
            </el-row>
        </div>
    </y-dialog>
</template>
  
<script setup name="Statistic">

import * as echarts from 'echarts';
import { listAnalysisInfo } from "@/api/tools/analysis/info";

const { proxy } = getCurrentInstance();

const loading = ref(false);
const flowData = ref(new Map());
const timeFlowData = ref([]);

var timeFlowChat = null;
var flowRankChat = null;
var flowDistributeChat = null;


const props = defineProps({
    file: { type: String, default: "" },
});

/** 打开对话框事件 */
function open() {
    loading.value = true;
    listAnalysisInfo({ 'file': props.file, 'nopaginate': true }).then((res) => {
        timeFlowData.value = res.data;
        getFlowAnalysisData(timeFlowData.value);
        loading.value = false;
    }).then(() => {
        initTimeFlowChat();
        initFlowRankChat();
        initFlowDistributeChat();
    })
}

/** 关闭对话框事件 */
function close() {
    if (timeFlowChat) { timeFlowChat.dispose() }
    if (flowDistributeChat) { flowDistributeChat.dispose() }
    if (flowRankChat) { flowRankChat.dispose() }
}

/** 添加/修改对象后触发事件 */
function fullscreenChange() {
    close();
    open();
}

/** 将列表数据转换为列表中元素的统计 */
function getFlowAnalysisData(data) {
    for (let item of data) {
        let name = item.proto;
        let length = item.length;
        if (flowData.value.has(name)) {
            flowData.value.set(name, flowData.value.get(name) + length);
        } else {
            flowData.value.set(name, length);
        }
    }
}

/** 初始化时间流量统计数据 */
function initTimeFlowChat() {
    timeFlowChat = echarts.init(proxy.$refs.timeFlowContainer)
    timeFlowChat.setOption({
        title: {
            text: '时间流量',
            left: 'center'
        },
        tooltip: {
            trigger: 'axis'
        },
        grid: {
            left: '5%',
            right: '15%',
            bottom: '10%'
        },
        xAxis: {
            data: timeFlowData.value.map(function (item) {
                return item['time'];
            })
        },
        yAxis: {},
        toolbox: {
            right: 10,
            feature: {
                dataZoom: {
                    yAxisIndex: 'none'
                },
                restore: {},
                saveAsImage: {}
            }
        },
        dataZoom: [
            {
                show: true,
                start: 95,
                end: 100
            },
            {
                type: 'inside',
                start: 95,
                end: 100
            },
        ],
        visualMap: {
            top: 50,
            right: 10,
            pieces: [
                {
                    gt: 0,
                    lte: 500,
                    color: '#93CE07'
                },
                {
                    gt: 500,
                    lte: 1000,
                    color: '#FBDB0F'
                },
                {
                    gt: 1000,
                    lte: 1500,
                    color: '#FC7D02'
                },
                {
                    gt: 1500,
                    color: '#FD0100'
                }
            ],
            outOfRange: {
                color: '#999'
            }
        },
        series: [
            {
                name: '流量',
                type: 'line',
                data: timeFlowData.value.map(function (item) {
                    return item['length'];
                }),
                markLine: {
                    silent: true,
                    lineStyle: {
                        color: '#333'
                    },
                    data: [
                        {
                            yAxis: 500
                        },
                        {
                            yAxis: 1000
                        },
                        {
                            yAxis: 1500
                        }
                    ]
                }
            }
        ]
    })
};

/** 初始化流量排名统计数据 */
function initFlowRankChat() {
    flowRankChat = echarts.init(proxy.$refs.flowRankContainer)
    flowRankChat.setOption({
        title: {
            text: '协议排名',
            left: 'center'
        },
        legend: {
            type: 'scroll',
            orient: 'vertical',
            right: 10,
            top: 20,
            bottom: 20,
            data: Array.from(flowData.value.keys()),
        },
        tooltip: {
            trigger: 'item'
        },
        toolbox: {
            show: true,
            feature: {
                mark: { show: true },
                dataView: { show: true, readOnly: false },
                restore: { show: true },
                saveAsImage: { show: true }
            }
        },
        series: [
            {
                name: '协议名称',
                type: 'pie',
                radius: '50%',
                data: Array.from(flowData.value, ([name, value]) => ({ name, value })),
                emphasis: {
                    itemStyle: {
                        shadowBlur: 10,
                        shadowOffsetX: 0,
                        shadowColor: 'rgba(0, 0, 0, 0.5)'
                    }
                }
            }
        ]
    })
};

/** 初始化协议流量统计数据 */
function initFlowDistributeChat() {
    flowDistributeChat = echarts.init(proxy.$refs.flowDistributeContainer)
    flowDistributeChat.setOption({
        title: {
            text: '协议分布',
            left: 'center'
        },
        tooltip: {
            trigger: 'axis'
        },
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
        calculable: true,
        grid: {
            top: '12%',
            left: '1%',
            right: '10%',
            containLabel: true
        },
        xAxis: [
            {
                type: 'category',
                data: Array.from(flowData.value.keys()),
                axisTick: {
                    alignWithLabel: true
                }
            }
        ],
        yAxis: [
            {
                type: 'value'
            }
        ],
        dataZoom: [
            {
                show: true,
                start: 94,
                end: 100
            },
            {
                type: 'inside',
                start: 94,
                end: 100
            },
            {
                show: true,
                yAxisIndex: 0,
                filterMode: 'empty',
                width: 30,
                height: '80%',
                showDataShadow: false,
                left: '93%'
            }
        ],
        series: [
            {
                name: '流量',
                type: 'bar',
                data: Array.from(flowData.value.values())
            }
        ]
    })
};

</script>