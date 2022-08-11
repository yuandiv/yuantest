<template>
  <div class="app-container">
    <!--对象搜索树型列表-->
    <el-form
      :model="queryParams"
      ref="queryRef"
      :inline="true"
      v-show="showSearch"
      label-width="68px"
    >
      <el-form-item label="任务名称" prop="jobName">
        <el-input
          v-model="queryParams.jobName"
          placeholder="请输入任务名称"
          clearable
          style="width: 240px"
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="日志编号" prop="jobGroup">
        <el-input
          v-model="queryParams.jobLogId"
          placeholder="请输入日志编号"
          clearable
          style="width: 240px"
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="用例编号" prop="jobGroup">
        <el-input
          v-model="queryParams.tcNumber"
          placeholder="请输入用例编号"
          clearable
          style="width: 240px"
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="执行结果" prop="jobGroup">
        <el-input
          v-model="queryParams.result"
          placeholder="请输入执行结果"
          clearable
          style="width: 240px"
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="执行时间" style="width: 308px">
        <el-date-picker
          v-model="dateRange"
          value-format="YYYY-MM-DD"
          type="daterange"
          range-separator="-"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
        ></el-date-picker>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery"
          >搜索</el-button
        >
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!--对象操作-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['ptms:job:export']"
          >导出</el-button
        >
      </el-col>
      <!-- <el-col :span="1.5">
        <el-button type="warning" plain icon="Close" @click="handleClose"
          >关闭</el-button
        >
      </el-col> -->
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList">
      </right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table
      v-loading="loading"
      :data="testlogList"
      @selection-change="handleSelectionChange"
    >
      <el-table-column
        label="用例编号"
        align="center"
        key="tcNumber"
        prop="tcNumber"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="协议名称"
        align="center"
        key="protoName"
        prop="protoName"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="字段名称"
        align="center"
        key="fieldName"
        prop="fieldName"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="期望值"
        align="center"
        key="expect"
        prop="expect"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="实际值"
        align="center"
        key="expect"
        prop="expect"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="执行时间"
        align="center"
        prop="createTime"
        sortable
        width="160"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column
        label="执行结果"
        align="center"
        key="expect"
        prop="expect"
        :show-overflow-tooltip="true"
        sortable
      />
    </el-table>

    <!--列表分页-->
    <pagination
      v-show="total > 0"
      :total="total"
      v-model:page="queryParams.page"
      v-model:limit="queryParams.limit"
      @pagination="getList"
    />
  </div>
</template>

<script setup name="TestLog">
import { getJob } from "@/api/ptms/job";
import { listTestLog } from "@/api/ptms/log/testcase";

const route = useRoute();
const { proxy } = getCurrentInstance();

const testlogList = ref([]);
const open = ref(false);
const loading = ref(true);
const showSearch = ref(true);
const ids = ref([]);
const multiple = ref(true);
const total = ref(0);
const dateRange = ref([]);

const data = reactive({
  form: {},
  queryParams: {
    page: 1,
    limit: 10,
    joblog: route.query.joblog,
    jobName: undefined,
    tcNumber: undefined,
    protoName:undefined,
    fieldName:undefined,
    type: undefined,
    status: undefined,
  },
});

console.log(route.params);

const { queryParams, form, rules } = toRefs(data);

/** 查询执行日志列表 */
function getList() {
  loading.value = true;
  listTestLog(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (response) => {
      testlogList.value = response.data.rows;
      total.value = response.data.total;
      loading.value = false;
    }
  );
}
// 返回按钮
function handleClose() {
  const obj = { path: "/ptms/log" };
  proxy.$tab.closeOpenPage(obj);
}
/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.page = 1;
  getList();
}
/** 重置按钮操作 */
function resetQuery() {
  dateRange.value = [];
  proxy.resetForm("queryRef");
  handleQuery();
}
// 多选框选中数据
function handleSelectionChange(selection) {
  ids.value = selection.map((item) => item.id);
  multiple.value = !selection.length;
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download(
    "ptms/jobLog/export",
    {
      ...queryParams.value,
    },
    `test_log_${new Date().getTime()}.xlsx`
  );
}

// (() => {
//   const jobId = route.query.jobId;
//   if (jobId !== undefined && jobId != 0) {
//     getJob(jobId).then(response => {
//       queryParams.value.jobName = response.data.jobName;
//       queryParams.value.jobGroup = response.data.jobGroup;
//       getList();
//     });
//   } else {
//     getList();
//   }
// })();

getList();
</script>
