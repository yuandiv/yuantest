<template>
    <el-table :data="props.steps" border style="width: 100%">
        <el-table-column prop="id" label="编号" width="60">
        </el-table-column>
        <el-table-column prop="step" label="步骤" :show-overflow-tooltip="true">
            <template #default="scope">
                <el-input v-model="scope.row.step" type="textarea" />
            </template>
        </el-table-column>
        <el-table-column prop="exp" label="预期" :show-overflow-tooltip="true">
            <template #default="scope">
                <el-input v-model="scope.row.exp" type="textarea" />
            </template>
        </el-table-column>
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
    </el-table>
</template>

<script setup name="Steps">

const props = defineProps({
    steps: {},
})

/** 添加测试用例步骤 */
function handleAddStep(row) {
    const step = {
        id: row.id + 1,
        step: '',
        exp: '',
    }
    props.steps.splice(row.id, 0, step)
    props.steps.map(comfortList)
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
</script>