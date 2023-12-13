<template>
    <y-dialog @open="open" @close="close" @fullscreenChange="fullscreenChange" width="1000px" append-to-body>
        <el-row>
            <el-col :xs="24" :sm="24" :lg="24">
                <div ref="flowAnalysisContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
            </el-col>
        </el-row>
        <el-row :gutter="10">
            <el-col :xs="24" :sm="24" :lg="8">
                <div ref="trafficRankContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
            </el-col>
            <el-col :xs="24" :sm="24" :lg="16">
                <div ref="protoAnalysisContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
            </el-col>
        </el-row>
    </y-dialog>
</template>
  
<script setup name="Statistic">

import * as echarts from 'echarts';
import { listAnalysisInfo } from "@/api/tools/analysis/info";

const { proxy } = getCurrentInstance();

var timeFlowChat = null;
var protoFlowChat = null;
var trafficRankChat = null;
const timeFlowData = ref([]);
const protoFlowData = ref([]);
const trafficRankData = ref([]);

const props = defineProps({
    file: { type: String, default: "" },
});

/** 打开对话框事件 */
function open() {
    listAnalysisInfo({ 'file': props.file, 'nopaginate': true }).then((res) => {
        timeFlowData.value = res.data;
        getProtoAnalysisData(timeFlowData.value)
    }).then(() => {
        initTimeFlowChat();
        initProtoFlowChat();
        initTrafficRankChat();
    })
}

/** 关闭对话框事件 */
function close() {
    if (timeFlowChat) { timeFlowChat.dispose() }
    if (protoFlowChat) { protoFlowChat.dispose() }
    if (trafficRankChat) { trafficRankChat.dispose() }
}

/** 添加/修改对象后触发事件 */
function fullscreenChange() {
    close();
    open();
}

/** 将列表数据转换为列表中元素的统计 */
function getProtoAnalysisData(data) {
    const protoData = new Map();

    for (let item of data) {
        let name = item.proto;
        let length = item.length;
        if (protoData.has(name)) {
            protoData.set(name, protoData.get(name) + length);
        } else {
            protoData.set(name, length);
        }
    }
    protoFlowData.value.push(Array.from(protoData.keys()), Array.from(protoData.values()))
    trafficRankData.value = Array.from(protoData, ([name, value]) => ({ name, value }));
}

/** 初始化分析统计数据 */
function initTimeFlowChat() {
    timeFlowChat = echarts.init(proxy.$refs.flowAnalysisContainer)
    timeFlowChat.setOption({
        title: {
            text: '时间流量图',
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
                startValue: '2014-06-01'
            },
            {
                type: 'inside'
            }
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
                    color: '#AA069F'
                },
                {
                    gt: 1000,
                    color: '#AC3B2A'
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
                        }
                    ]
                }
            }
        ]
    })
};

/** 初始化分析统计数据 */
function initProtoFlowChat() {
    protoFlowChat = echarts.init(proxy.$refs.protoAnalysisContainer)
    protoFlowChat.setOption({
        title: {
            text: '协议流量图',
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
                data: protoFlowData.value[0],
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
        series: [
            {
                name: '流量',
                type: 'bar',
                barWidth: '60%',
                data: protoFlowData.value[1]
            }
        ]
    })
};

/** 初始化用例分析统计数据 */
function initTrafficRankChat() {
    trafficRankChat = echarts.init(proxy.$refs.trafficRankContainer)
    trafficRankChat.setOption({
        title: {
            text: '流量分布',
            left: 'center'
        },
        legend: {
            orient: 'vertical',
            left: 'left'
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
                data: trafficRankData.value,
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

</script>