<template>
    <div class="app-container">
        <!--对象搜索树型列表-->
        <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
            <el-form-item label="执行状态" prop="status">
                <y-select v-model="queryParams.status" placeholder="请选择执行状态" :options="tms_job_status" />
            </el-form-item>
            <el-form-item label="执行时间" style="width: 308px">
                <el-date-picker v-model="dateRange" value-format="YYYY-MM-DD" type="daterange" range-separator="-"
                    start-placeholder="开始日期" end-placeholder="结束日期"></el-date-picker>
            </el-form-item>
            <el-form-item>
                <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
                <el-button icon="Refresh" @click="resetQuery">重置</el-button>
            </el-form-item>
        </el-form>

        <!--对象操作-->
        <el-row :gutter="10" class="mb8">
            <el-col :span="1.5">
                <el-button type="primary" plain icon="Back" @click="handleBack">返回</el-button>
            </el-col>
            <el-col :span="1.5">
                <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
                    v-hasPermi="['tms:job:remove']">删除</el-button>
            </el-col>
            <el-col :span="1.5">
                <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
                    v-hasPermi="['tms:job:remove_all']">删除所有</el-button>
            </el-col>

            <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns"></right-toolbar>
        </el-row>

        <!--对象列表-->
        <el-table v-loading="loading" :data="jobExecutionList" @selection-change="handleSelectionChange" border>
            <el-table-column type="selection" width="55" align="center" />
            <el-table-column label="序号" width="100" align="center" type="index" />
            <el-table-column label="执行编号" width="300" align="center" prop="id" v-if="columns[0].visible" sortable
                :show-overflow-tooltip="true">
                <template #default="scope">
                    <router-link :to="'/tms/job-log/index?job_execution=' + scope.row.id" class="link-type">
                        <span>{{ scope.row.id }}</span>
                    </router-link>
                </template>
            </el-table-column>
            <el-table-column label="执行状态" align="center" prop="status" v-if="columns[1].visible" sortable>
                <template #default="scope">
                    <dict-tag :options="tms_job_status" :value="scope.row.status" />
                </template>
            </el-table-column>
            <el-table-column label="执行进度" width="200" align="center" v-if="columns[2].visible" sortable>
                <template #default="scope">
                    <el-progress :percentage="scope.row.percentage" />
                </template>
            </el-table-column>

            <el-table-column label="开始时间" align="center" prop="run_time" width="180" v-if="columns[3].visible" sortable>
                <template #default="scope">
                    <span>{{ parseTime(scope.row.run_time) }}</span>
                </template>
            </el-table-column>
            <el-table-column label="结束时间" align="center" prop="finished" width="180" v-if="columns[4].visible" sortable>
                <template #default="scope">
                    <span>{{ parseTime(scope.row.finished) }}</span>
                </template>
            </el-table-column>
            <el-table-column label="执行耗时" align="center" prop="duration" width="180" v-if="columns[5].visible" sortable>
                <template #default="scope">
                    <span>{{ parseTime(scope.row.duration) }}</span>
                </template>
            </el-table-column>
            <el-table-column label="操作" align="center" width="240" class-name="small-padding fixed-width">
                <template #default="scope">
                    <el-tooltip content="删除" placement="top">
                        <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)"
                            v-hasPermi="['tms:job:remove']"></el-button>
                    </el-tooltip>
                </template>
            </el-table-column>
        </el-table>

        <!--列表分页-->
        <pagination v-show="total > 0" :total="total" v-model:page="queryParams.page" v-model:limit="queryParams.limit"
            @pagination="getList" />
    </div>
</template>

<script setup name="JobExecution">

import { listExecutionJob, delExecutionJob } from "@/api/tms/job/execution";

const route = useRoute();
const { proxy } = getCurrentInstance();
const { tms_job_status } = proxy.useDict(
    "tms_job_status",
);

const id = ref(null);
const ids = ref([]);
const total = ref(0);
const loading = ref(true);
const showSearch = ref(true);
const single = ref(true);
const multiple = ref(true);
const dateRange = ref([]);
const jobExecutionList = ref([]);

// 列显隐信息
const columns = ref([
    { key: 0, label: `执行编号`, visible: true },
    { key: 1, label: `执行状态`, visible: true },
    { key: 2, label: `执行进度`, visible: true },
    { key: 3, label: `开始时间`, visible: true },
    { key: 4, label: `结束时间`, visible: true },
    { key: 5, label: `执行耗时`, visible: true },
]);

const data = reactive({
    form: {},
    queryParams: {
        page: 1,
        limit: 10,
        status: undefined,
        job: route.query.job,
    },
});

const { queryParams } = toRefs(data);


/** 查询执行日志列表 */
function getList() {
    loading.value = true;
    listExecutionJob(proxy.addDateRange(queryParams.value, dateRange.value)).then(
        (response) => {
            jobExecutionList.value = response.data;
            total.value = response.total;
            loading.value = false;
        }
    );
}

/** 返回操作 */
function handleBack() {
    proxy.$router.back();
};

/** 搜索按钮操作 */
function handleQuery() {
    queryParams.value.page = 1;
    getList();
};

/** 重置按钮操作 */
function resetQuery() {
    dateRange.value = [];
    proxy.resetForm("queryRef");
    handleQuery();
};

/** 多选框选中数据 */
function handleSelectionChange(selection) {
    ids.value = selection.map((item) => item.id);
    single.value = selection.length != 1;
    multiple.value = !selection.length;
};

/** 删除按钮操作 */
function handleDelete(row) {
    const ids = row.id || ids.value;
    proxy.$modal
        .confirm('是否确认删除协议编号为"' + ids + '"的数据项？')
        .then(function () {
            return delExecutionJob(ids);
        })
        .then(() => {
            getList();
            proxy.$modal.msgSuccess("删除成功");
        })
        .catch(() => { });
};

getList();
</script>
