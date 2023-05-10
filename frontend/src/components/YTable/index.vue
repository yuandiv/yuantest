<script setup name="YTable">
import Com from "./components/Com";
import YToolbar from '@/components/YToolbar'
import YPagination from '@/components/YPagination'

const { proxy } = getCurrentInstance()

const props = defineProps({
    selection: { type: Boolean, default: true },
    tableSchema: { type: Object, default: {} },
    queryParams: {
        type: Object,
        default: {
            page: 1,
            limit: 10,
        }
    },
})

const transferData = proxy.genTransferData(props.tableSchema)

/**
 * 设置Table列是否可见（应用于动态展示列的穿梭框）
 * @param {*} col 
 * @param {*} i 
 */
function tableColumnVisible(col, i) {

    if (col.component && col.component.name == 'Button') {
        return true
    } else {
        if (transferData[i]) {
            return transferData[i].visible
        } else {
            return true
        }
    }

}

function resetQuery() {
    proxy.$refs.toolbarRef.$refs.queryRef.reset()
}

/** 暴露组件属性 */
defineExpose({
    resetQuery,
})
</script>

<template>
    <div>
        <!-- 工具栏 -->
        <y-toolbar ref="toolbarRef" :transferData="transferData" :queryParams="queryParams" v-bind="$attrs" />

        <!--对象列表-->
        <el-table v-bind="$attrs">
            <!-- 默认插槽 -->
            <slot></slot>
            <el-table-column v-if="selection" type="selection" width="55" align="center" />
            <el-table-column label="序号" width="100" align="center" type="index">
                <template #default="scope">
                    {{ scope.$index + (queryParams.page - 1) * queryParams.limit + 1 }}
                </template>
            </el-table-column>
            <template v-for="(col, i) in tableSchema">
                <el-table-column v-if="tableColumnVisible(col, i)" align="center" :show-overflow-tooltip="true" sortable
                    v-bind="col">
                    <template #default="scope" v-if="col.component">
                        <Com :col=col :scope="scope" />
                    </template>
                </el-table-column>
            </template>
            <!-- 插入表格最后一行之后的插槽 -->
            <template #append>
                <slot name="append"> </slot>
            </template>
        </el-table>

        <!--列表分页-->
        <y-pagination v-model:page="queryParams.page" v-model:limit="queryParams.limit" v-bind="$attrs" />
    </div>
</template>