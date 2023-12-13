<template>
    <y-dialog @open="open" @close="close" @fullscreenChange="fullscreenChange" width="1000px" append-to-body>
        <el-row :gutter="32">
            <el-col :xs="24" :sm="24" :lg="24">
                <div ref="flowAnalysisContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
            </el-col>
        </el-row>
        <el-row :gutter="32">
            <el-col :xs="24" :sm="24" :lg="12">
                <div ref="protoAnalysisContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
            </el-col>
            <el-col :xs="24" :sm="24" :lg="12">
                <div ref="stepAnalysisContainer" style="height: 100%; min-height: 400px; width: 100%;"></div>
            </el-col>
        </el-row>
        <!-- <el-row>
            <div ref="resultContainer" style="height: 100%; min-height: 300px; width: 100%;"></div>
        </el-row> -->
    </y-dialog>
</template>
  
<script setup name="Statistic">

import * as echarts from 'echarts';
import { listAnalysisInfo } from "@/api/tools/analysis/info";

const { proxy } = getCurrentInstance();

var flowAnalysisChat = null;
var protoAnalysisChat = null;
var caseAnalysisChat = null;
var stepAnalysisChat = null;
var resultChat = null;
const resultData = ref([]);

const props = defineProps({
    file: { type: String, default: "" },
});

/** 打开对话框事件 */
function open() {
    listAnalysisInfo({ 'file': props.file, 'nopaginate': true }).then((res) => {
        resultData.value = res.data;
    }).then(() => {
        initFlowAnalysisChat();
        initProtoAnalysisChat();
        // initCaseAnalysisChat();
        // initStepAnalysisChat();
        // initResultChart();
    })
}

/** 关闭对话框事件 */
function close() {
    if (flowAnalysisChat) { flowAnalysisChat.dispose() }
    if (protoAnalysisChat) { protoAnalysisChat.dispose() }
    // if (caseAnalysisChat) { caseAnalysisChat.dispose() }
    // if (stepAnalysisChat) { stepAnalysisChat.dispose() }
    // if (resultChat) { resultChat.dispose() }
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

        if (protoData.has(name)) {
            protoData.set(name, protoData.get(name) + 1);
        } else {
            protoData.set(name, 1);
        }
    }

    return Array.from(protoData, ([name, value]) => ({ name, value }));
}

/** 初始化分析统计数据 */
function initFlowAnalysisChat() {
    flowAnalysisChat = echarts.init(proxy.$refs.flowAnalysisContainer)
    flowAnalysisChat.setOption({
        title: {
            text: '流量曲线图',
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
            data: resultData.value.map(function (item) {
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
                data: resultData.value.map(function (item) {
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
function initProtoAnalysisChat() {
    protoAnalysisChat = echarts.init(proxy.$refs.protoAnalysisContainer)
    protoAnalysisChat.setOption({
        title: {
            text: '协议统计',
            left: 'center'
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
        legend: {
            orient: 'vertical',
            left: 'left'
        },
        series: [
            {
                name: '协议名称',
                type: 'pie',
                radius: '50%',
                data: getProtoAnalysisData(resultData.value),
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

/** 初始化用例分析统计数据 */
function initCaseAnalysisChat() {
    caseAnalysisChat = echarts.init(proxy.$refs.caseAnalysisContainer)
    caseAnalysisChat.setOption({
        title: {
            text: '用例分析',
            subtext: resultData.value['case_analysis']['summary'],
            left: 'center'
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
        legend: {
            bottom: '5%',
            left: 'center'
        },
        series: [
            {
                name: '分析状态',
                type: 'pie',
                radius: '50%',
                data: [
                    { value: resultData.value['case_analysis']['todo'], name: '待分析' },
                    { value: resultData.value['case_analysis']['env'], name: '环境问题' },
                    { value: resultData.value['case_analysis']['case'], name: '用例问题' },
                    { value: resultData.value['case_analysis']['script'], name: '脚本问题' },
                    { value: resultData.value['case_analysis']['bug'], name: '产品缺陷' }
                ],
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

/** 初始化步骤分析统计数据 */
function initStepAnalysisChat() {
    stepAnalysisChat = echarts.init(proxy.$refs.stepAnalysisContainer)
    stepAnalysisChat.setOption({
        title: {
            text: '步骤分析',
            subtext: resultData.value['step_analysis']['summary'],
            left: 'center'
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
        legend: {
            bottom: '5%',
            left: 'center'
        },
        series: [
            {
                name: '分析状态',
                type: 'pie',
                radius: '50%',
                data: [
                    { value: resultData.value['step_analysis']['todo'], name: '待分析' },
                    { value: resultData.value['step_analysis']['env'], name: '环境问题' },
                    { value: resultData.value['step_analysis']['case'], name: '用例问题' },
                    { value: resultData.value['step_analysis']['script'], name: '脚本问题' },
                    { value: resultData.value['step_analysis']['bug'], name: '产品缺陷' }
                ],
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

/** 初始化测试用例执行结果数据 */
function initResultChart() {
    resultChat = echarts.init(proxy.$refs.resultContainer)
    resultChat.setOption({
        title: {
            text: '执行结果',
            left: 'center'
        },
        tooltip: {
            trigger: 'axis',
            axisPointer: {
                type: 'shadow'
            }
        },
        legend: {
            top: '10%',
            left: 'center'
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
        grid: {
            left: '3%',
            right: '4%',
            bottom: '3%',
            containLabel: true
        },
        xAxis: [
            {
                type: 'category',
                data: resultData.value['number'],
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
                data: resultData.value['pass'],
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
                data: resultData.value['fail'],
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
                data: resultData.value['block'],
                itemStyle: {
                    color: 'orange'
                }
            }
        ]
    })
};
</script>