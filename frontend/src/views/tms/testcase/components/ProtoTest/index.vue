<template>
    <el-table :data="props.steps" border style="width: 100%" @row-dblclick="handleRowDblClick">
        <el-table-column prop="id" label="编号" width="60">
        </el-table-column>
        <el-table-column prop="step" label="步骤" />
        <el-table-column prop="exp" label="预期" />
        <el-table-column label="操作" align="center" width="110" class-name="small-padding fixed-width">
            <template #default="scope">
                <el-tooltip content="添加" placement="top">
                    <el-button link type="primary" icon="Plus" @click="handleAddStep(scope.row)"></el-button>
                </el-tooltip>
                <el-tooltip content="删除" placement="top">
                    <el-button link type="primary" icon="Minus" @click="handleDelStep(scope.row)">
                    </el-button>
                </el-tooltip>
            </template>
        </el-table-column>

        <!-- 添加或修改对话框 -->
        <au-step :step="step" v-model="open" :title="title" @submited="submited" @close="open = false">
        </au-step>
    </el-table>
</template>

<script setup name="Steps">
import AuStep from "./AuStep";

const open = ref(false);
const title = ref("");
const step = ref({})

const props = defineProps({
    steps: {},
})

/** 步骤详细对话框事件 */
function handleRowDblClick(row) {
    handleAddStep(row)
}

/** 添加测试用例步骤 */
function handleAddStep(row) {
    step.value = row
    open.value = true
    title.value = "添加步骤"
}

/** 删除测试用例步骤 */
function handleDelStep(row) {
    if (row.id > 1) {
        props.steps.splice(row.id - 1, 1)
        props.steps.map(comfortList)
    }
}

/** 序列化列表中Id字段 */
function comfortList(v, i, a) {
    v.id = i + 1
}

/** 添加/修改对象后触发添加步骤事件 */
function submited(row) {
    const step = {
        id: row.id + 1,
        step: row.step,
        exp: row.exp,
        proto: row.proto,
        field: row.field,
        pcap: row.pcap,
        rule: row.rule
    }
    props.steps.splice(row.id, 0, step)
    props.steps.map(comfortList)
}
</script>