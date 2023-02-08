<template>
    <el-table :data="props.steps" border style="width: 100%">
        <el-table-column prop="id" label="编号" width="60" />
        <el-table-column label="字段" align="center" prop="field" :show-overflow-tooltip="true" v-if="props.type == '8'">
            <template #default="scope">
                <y-tree-select v-model="scope.row.field" placeholder="请选择协议字段" :getOptions="treeselect"
                    :params="queryParams" />
            </template>
        </el-table-column>
        <el-table-column label="数据包" align="center" prop="pcap" :show-overflow-tooltip="true" v-if="props.type == '8'">
            <template #default="scope">
                <el-input v-model="scope.row.pcap" type="textarea" :rows="1" />
            </template>
        </el-table-column>
        <el-table-column label="规则" align="center" prop="rule" :show-overflow-tooltip="true" v-if="props.type == '8'">
            <template #default="scope">
                <el-input v-model="scope.row.rule" type="textarea" :rows="1" />
            </template>
        </el-table-column>
        <el-table-column label="请求方法" align="center" prop="method" v-if="props.type == '7'" style="width: 100%">
            <template #default="scope">
                <y-select v-model="scope.row.method" placeholder="GET" :options="sys_req_method" />
            </template>
        </el-table-column>
        <el-table-column label="请求地址" align="center" prop="url" :show-overflow-tooltip="true" v-if="props.type == '7'">
            <template #default="scope">
                <el-input v-model="scope.row.url" type="textarea" :rows="1" />
            </template>
        </el-table-column>
        <el-table-column label="步骤" align="center" prop="step" :show-overflow-tooltip="true">
            <template #default="scope">
                <el-input v-model="scope.row.step" type="textarea" :rows="1" />
            </template>
        </el-table-column>
        <el-table-column label="预期" align="center" prop="exp" :show-overflow-tooltip="true">
            <template #default="scope">
                <el-input v-model="scope.row.exp" type="textarea" :rows="1" />
            </template>
        </el-table-column>
        <el-table-column label="操作" fixed="right" align="center" width="120" class-name="small-padding fixed-width">
            <template #default="scope">
                <el-tooltip content="添加" placement="top">
                    <el-button link type="primary" icon="Plus" @click="handleStepAdd(scope.row)"></el-button>
                </el-tooltip>
                <el-tooltip content="删除" placement="top">
                    <el-button link type="primary" icon="Minus" @click="handleStepDel(scope.row)">
                    </el-button>
                </el-tooltip>
            </template>
        </el-table-column>
    </el-table>
    <el-button icon="ArrowDownBold" class="mt-4" style="width: 100%" @click="handleAddStep">添加步骤</el-button>
</template>

<script setup name="Steps">

import { treeselect } from "@/api/sms/protocol/type"

const { proxy } = getCurrentInstance();
const { sys_req_method } = proxy.useDict("sys_req_method");

const props = defineProps({
    module: undefined,
    steps: {},
    type: '0',
})

const data = reactive({
    queryParams: {
        module: props.module,
        status: undefined,
    }
})

const { queryParams } = toRefs(data);

/** 添加测试用例步骤 */
function handleStepAdd(row) {
    const step = {
        id: row.id + 1,
        step: '',
        exp: '',
    }
    props.steps.splice(row.id, 0, step)
    props.steps.map(comfortList)
}

/** 添加测试用例步骤 */
function handleAddStep() {
    const step = {
        id: props.steps.length + 1,
        step: '',
        exp: '',
    }
    props.steps.push(step)
}

/** 删除测试用例步骤 */
function handleStepDel(row) {
    props.steps.splice(row.id - 1, 1)
    props.steps.map(comfortList)
}

/** 序列化列表中Id字段 */
function comfortList(v, i, a) {
    v.id = i + 1
}
</script>