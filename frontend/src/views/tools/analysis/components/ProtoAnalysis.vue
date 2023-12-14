<template>
    <y-dialog @open="open" @close="close" @fullscreenChange="fullscreenChange" width="1000px" append-to-body>
        <div v-loading="loading">
            <el-row>
                <el-col :xs="24" :sm="24" :lg="24">
                    <div ref="packetLengthContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
                </el-col>
            </el-row>
            <el-row>
                <el-col :xs="24" :sm="24" :lg="12">
                    <div ref="protoDistributeContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
                </el-col>
                <el-col :xs="24" :sm="24" :lg="12">
                    <div ref="protoRankContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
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
const protoData = ref(new Map());
const packetLengthData = ref([]);

var packetLengthChat = null;
var protoRankChat = null;
var protoDistributeChat = null;


const props = defineProps({
    file: { type: String, default: "" },
});

/** 打开对话框事件 */
function open() {
    loading.value = true;
    listAnalysisInfo({ 'file': props.file, 'nopaginate': true }).then((res) => {
        packetLengthData.value = res.data;
        getProtoAnalysisData(packetLengthData.value);
        loading.value = false;
    }).then(() => {
        initPacketLengthChat();
        initProtoRankChat();
        initProtoDistributeChat();
    })
}

/** 关闭对话框事件 */
function close() {
    if (packetLengthChat) { packetLengthChat.dispose() }
    if (protoDistributeChat) { protoDistributeChat.dispose() }
    if (protoRankChat) { protoRankChat.dispose() }
}

/** 添加/修改对象后触发事件 */
function fullscreenChange() {
    close();
    open();
}

/** 将列表数据转换为列表中元素的统计 */
function getProtoAnalysisData(data) {
    for (let item of data) {
        let name = item.proto;
        if (protoData.value.has(name)) {
            protoData.value.set(name, protoData.value.get(name) + 1);
        } else {
            protoData.value.set(name, 1);
        }
    }
}

/** 初始化时间流量统计数据 */
function initPacketLengthChat() {
    packetLengthChat = echarts.init(proxy.$refs.packetLengthContainer)
    packetLengthChat.setOption({
        title: {
            text: '包长统计',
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
            data: packetLengthData.value.map(function (item) {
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
                name: '包长',
                type: 'line',
                data: packetLengthData.value.map(function (item) {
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
function initProtoRankChat() {
    protoRankChat = echarts.init(proxy.$refs.protoRankContainer)
    protoRankChat.setOption({
        title: {
            text: '流量排名',
            left: 'center'
        },
        legend: {
            type: 'scroll',
            orient: 'vertical',
            right: 10,
            top: 20,
            bottom: 20,
            data: Array.from(protoData.value.keys()),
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
                data: Array.from(protoData.value, ([name, value]) => ({ name, value })),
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
function initProtoDistributeChat() {
    protoDistributeChat = echarts.init(proxy.$refs.protoDistributeContainer)
    protoDistributeChat.setOption({
        title: {
            text: '流量分布',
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
                data: Array.from(protoData.value.keys()),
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
                name: '数量',
                type: 'bar',
                data: Array.from(protoData.value.values())
            }
        ]
    })
};

</script>