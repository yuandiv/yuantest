<template>
    <div>
        <!--对象搜索-->
        <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="80px">
            <el-form-item label="用例名称" prop="name">
                <el-input v-model="queryParams.name" placeholder="请输入用例名称" clearable @keyup.enter="handleQuery" />
            </el-form-item>
            <el-form-item label="协议名称" prop="protocol">
                <y-select v-model="queryParams.module" placeholder="请选择协议名称" :getOptions="listType"
                    :params="queryParams" />
            </el-form-item>
            <el-form-item label="字段名称" prop="field">
                <y-select v-model="queryParams.field" placeholder="请选择字段名称" :getOptions="listField"
                    :params="queryParams" />
            </el-form-item>
            <el-form-item label="用例类型" prop="status">
                <y-select v-model="queryParams.type" placeholder="请选择用例类型" :options="sms_protocase_type" />
            </el-form-item>
            <el-form-item>
                <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
                <el-button icon="Refresh" @click="resetQuery">重置</el-button>
            </el-form-item>
        </el-form>

        <!--对象操作-->
        <el-row :gutter="10" class="mb8">
            <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns"></right-toolbar>
        </el-row>

        <!--对象列表-->
        <el-table ref="bindTableRef" v-loading="loading" row-key="id" :data="testList"
            @current-change="handleCurrentChange" border highlight-current-row>
            <el-table-column width="50" align="center">
                <template #default="scope">
                    <el-radio :label="scope.row.name" v-model="radioId">{{ '' }}</el-radio>
                </template>
            </el-table-column>
            <el-table-column label="序号" width="100" align="center" type="index">
                <template #default="scope">
                    {{ scope.$index + (queryParams.page - 1) * queryParams.limit + 1 }}
                </template>
            </el-table-column>
            <el-table-column label="用例编号" align="center" prop="number" v-if="columns[0].visible" sortable />
            <el-table-column label="用例名称" align="center" prop="name" v-if="columns[1].visible" sortable />
            <el-table-column label="用例类型" align="center" prop="type" v-if="columns[2].visible" sortable>
                <template #default="scope">
                    <dict-tag :options="sms_protocase_type" :value="scope.row.type" />
                </template>
            </el-table-column>
            <el-table-column label="协议名称" align="center" prop="proto_name" v-if="columns[3].visible" sortable />
            <el-table-column label="字段名称" align="center" prop="field_name" v-if="columns[4].visible" sortable />
            <el-table-column label="期望值" align="center" prop="expect" v-if="columns[5].visible" sortable />
            <el-table-column label="状态" align="center" prop="status" v-if="columns[6].visible" sortable>
                <template #default="scope">
                    <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
                </template>
            </el-table-column>
            <el-table-column label="创建时间" align="center" prop="create_time" v-if="columns[7].visible" sortable
                width="160">
                <template #default="scope">
                    <span>{{ parseTime(scope.row.create_time) }}</span>
                </template>
            </el-table-column>
        </el-table>

        <!--列表分页-->
        <pagination v-show="total > 0" :total="total" v-model:page="queryParams.page" v-model:limit="queryParams.limit"
            @pagination="getList" />
    </div>
</template>

<script setup name="ProtocolList">
import { listType } from "@/api/sms/protocol/type";
import { listField } from "@/api/sms/protocol/field";
import {
    listTest,
} from "@/api/sms/protocol/test";

const { proxy } = getCurrentInstance();
const { sms_protocase_type, sys_normal_disable } = proxy.useDict(
    "sms_protocase_type",
    "sys_normal_disable"
);

const currentRow = ref(null);
const radioId = ref(null)
const loading = ref(false);
const showSearch = ref(false);
const total = ref(0);
const testList = ref([]);
const dateRange = ref([]);

// 列显隐信息
const columns = ref([
    { key: 0, label: `用例编号`, visible: true },
    { key: 1, label: `用例名称`, visible: true },
    { key: 2, label: `用例类型`, visible: true },
    { key: 3, label: `协议名称`, visible: false },
    { key: 3, label: `字段名称`, visible: false },
    { key: 4, label: `期望值`, visible: true },
    { key: 5, label: `状态`, visible: true },
    { key: 6, label: `创建时间`, visible: true },
]);

const data = reactive({
    queryParams: {
        product: undefined,
        module: undefined,
        protocol: undefined,
        field: undefined,
        name: undefined,
        type: undefined,
        status: undefined,
        page: 1,
        limit: 10,
    },
});

const { queryParams } = toRefs(data);

/** 查询协议类型列表 */
function getList() {
    loading.value = true;
    listTest(proxy.addDateRange(queryParams.value, dateRange.value)).then((res) => {
        testList.value = res.data;
        total.value = res.total;
        loading.value = false;
    });
};

/** 多选框选中数据 */
function handleCurrentChange(row) {
    console.log(row)
    currentRow.value = row
    radioId.value = row.id
};

/** 搜索按钮操作 */
function handleQuery(params = {}) {
    if (params.value) {
        queryParams.value = params.value
    }
    queryParams.value.page = 1;
    getList();
}

/** 重置按钮操作 */
function resetQuery() {
    dateRange.value = [];
    proxy.resetForm("queryRef");
    handleQuery();
};

/** Expose方法 */
defineExpose({
    handleQuery,
    currentRow,
});

</script>
