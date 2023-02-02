<template>
  <div class="app-container">
    <!--对象搜索树型列表-->
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="用例编号" prop="tcNumber">
        <el-input v-model="queryParams.tcNumber" placeholder="请输入用例编号" clearable style="width: 240px"
          @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="用例名称" prop="tcName">
        <el-input v-model="queryParams.tcName" placeholder="请输入用例名称" clearable style="width: 240px"
          @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="用例类型" prop="tcType">
        <el-input v-model="queryParams.tcType" placeholder="请输入用例类型" clearable style="width: 240px"
          @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="执行结果" prop="status">
        <y-select v-model="queryParams.status" placeholder="请选择执行结果" :options="tms_job_status" />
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
        <el-button type="primary" plain icon="Check" @click="handleAnalysis" v-hasPermi="['tms:log:analysis']"
          :disabled="multiple">分析
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Download" @click="handleExport" v-hasPermi="['tms:log:export']">导出
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" @click="handleDelete" v-hasPermi="['tms:log:delete']">删除
        </el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns">
      </right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table v-loading="loading" row-key="id" :data="joblogList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="50" align="center" reserve-selection />
      <el-table-column label="序号" width="100" align="center" type="index">
        <template #default="scope">
          {{ scope.$index + (queryParams.page - 1) * queryParams.limit + 1 }}
        </template>
      </el-table-column>
      <el-table-column label="日志编号" width="300" align="center" prop="id" v-if="columns[0].visible" sortable
        :show-overflow-tooltip="true" />
      <el-table-column label="用例编号" align="center" prop="number" v-if="columns[1].visible" sortable
        :show-overflow-tooltip="true">
        <template #default="scope">
          <router-link :to="'/tms/testcase-info/index/' + scope.row.testcase" class="link-type">
            <span>{{ scope.row.number }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column label="用例名称" align="center" key="name" prop="name" :show-overflow-tooltip="true"
        v-if="columns[2].visible" sortable />
      <el-table-column label="优先级" width="100" align="center" prop="level" v-if="columns[3].visible" sortable
        :show-overflow-tooltip="true">
        <template #default="scope">
          <dict-tag :options="sys_priority_level" :value="scope.row.level" />
        </template>
      </el-table-column>
      <el-table-column label="用例类型" align="center" prop="type" v-if="columns[4].visible" :show-overflow-tooltip="true"
        sortable>
        <template #default="scope">
          <dict-tag :options="tms_tc_type" :value="scope.row.type" />
        </template>
      </el-table-column>
      <el-table-column label="执行人" align="center" prop="creator_name" v-if="columns[5].visible" sortable
        :show-overflow-tooltip="true" />
      <el-table-column label="执行结果" align="center" prop="status" v-if="columns[6].visible" sortable>
        <template #default="scope">
          <dict-tag :options="tms_job_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="初始化时间" align="center" prop="create_time" v-if="columns[7].visible" sortable width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="开始时间" align="center" prop="run_time" v-if="columns[8].visible" sortable width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.run_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="结束时间" align="center" prop="finished" v-if="columns[9].visible" sortable width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.finished) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" v-if="columns[10].visible" :show-overflow-tooltip="true"
        sortable />

      <el-table-column label="操作" fixed="right" align="center" width="200" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-tooltip v-if="scope.row.job_type === '0'" content="手工执行" placement="top">
            <el-button link type="primary" icon="CaretRight" @click="handleRun(scope.row)" v-hasPermi="['tms:job:run']">
            </el-button>
          </el-tooltip>
          <el-tooltip content="历史结果" placement="top">
            <el-button link type="primary" icon="ChatLineSquare" @click="handleHistory(scope.row)"
              v-hasPermi="['tms:job:history']"></el-button>
          </el-tooltip>
          <el-tooltip v-if="scope.row.job_type === '1'" content="执行日志" placement="top">
            <el-button link type="primary" icon="ChatDotSquare" @click="handleJobLog(scope.row)"
              v-hasPermi="['tms:job:log']"></el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)"
              v-hasPermi="['tms:job:delete']"></el-button>
          </el-tooltip>
        </template>
      </el-table-column>
    </el-table>

    <!--列表分页-->
    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.page" v-model:limit="queryParams.limit"
      @pagination="getList" />

    <!-- 用例执行对话框 -->
    <manual :id="id" v-model="openManual" :title="title" :updateJob="updateJob" :getJobLog="getJobLog"
      :listJobLog="listJobLog" :updateJobLog="updateJobLog" :updateExecutionJob="updateExecutionJob"
      @submited="submited" @close="openManual = false">
    </manual>

    <!-- 用例执行历史对话框 -->
    <history :id="id" v-model="openHistory" :title="title" :listTestRecord="listTestRecord"
      @close="openHistory = false">
    </history>

    <!-- 用例执行对话框 -->
    <analysis :data="selected" v-model="openAnalysis" :title="title" :updateJobLog="updateJobLog" @submited="submited"
      @close="openAnalysis = false">
    </analysis>

    <!-- 用例日志详情展示 -->
    <el-dialog title="执行日志" v-model="open" width="1000px" @close="open = false" append-to-body>
      <el-form :model="form" label-width="100px">
        <el-input :rows="8" readonly="readonly" prop="detail" label-width="100px" v-model="form.detail"
          type="textarea" />
      </el-form>
    </el-dialog>
  </div>
</template>

<script setup name="JobLog">
import { updateJob } from "@/api/tms/job";
import { listExecutionJob, updateExecutionJob } from "@/api/tms/job/execution";
import {
  getJobLog,
  listJobLog,
  delJobLog,
  updateJobLog,
  listTestRecord,
} from "@/api/tms/job/log";
import Manual from "./components/Manual";
import History from "./components/History";
import Analysis from "./components/Analysis";

const route = useRoute();
const { proxy } = getCurrentInstance();
const { tms_job_status, tms_tc_type, sys_priority_level } = proxy.useDict(
  "tms_job_status",
  "tms_tc_type",
  "sys_priority_level"
);

const id = ref(null);
const ids = ref([]);
const open = ref(false);
const openManual = ref(false);
const openHistory = ref(false);
const openAnalysis = ref(false);
const title = ref("");
const joblogList = ref([]);
const loading = ref(true);
const showSearch = ref(false);
const multiple = ref(true);
const total = ref(0);
const dateRange = ref([]);
const selected = ref([]);

// 列显隐信息
const columns = ref([
  { key: 0, label: `日志编号`, visible: false },
  { key: 1, label: `用例编号`, visible: true },
  { key: 2, label: `用例名称`, visible: true },
  { key: 3, label: `优先级`, visible: true },
  { key: 4, label: `用例类型`, visible: true },
  { key: 5, label: `执行人`, visible: true },
  { key: 6, label: `执行结果`, visible: true },
  { key: 7, label: `初始化时间`, visible: false },
  { key: 8, label: `开始时间`, visible: true },
  { key: 9, label: `结束时间`, visible: true },
  { key: 10, label: `备注`, visible: false },
]);

const data = reactive({
  form: {},
  queryParams: {
    job: route.query.job,
    job_execution: route.query.job_execution,
    testcase: route.query.testcase,
    tcNumber: undefined,
    protoName: undefined,
    fieldName: undefined,
    type: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  },
});

const { queryParams, form } = toRefs(data);

/** 查询执行列表 */
function getExecutionList() {
  return new Promise((resolve, reject) => {
    resolve(
      listExecutionJob({ job: queryParams.value.job }).then((res) => {
        if (res.data[0]) {
          queryParams.value.job_execution = res.data[0].id
        }
      }))
  })
}

/** 查询执行日志列表 */
async function getList() {
  loading.value = true;
  if (!queryParams.value.job_execution) {
    await getExecutionList()
  }
  listJobLog(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (res) => {
      joblogList.value = res.data;
      total.value = res.total;
      loading.value = false;
    }
  );
}

/** 返回操作 */
function handleBack() {
  proxy.$router.back();
};

/** 搜索操作 */
function handleQuery() {
  queryParams.value.page = 1;
  getList();
}

/** 重置操作 */
function resetQuery() {
  dateRange.value = [];
  proxy.resetForm("queryRef");
  handleQuery();
}

/**多选框选中数据操作 */
function handleSelectionChange(selection) {
  ids.value = selection.map((item) => item.id);
  multiple.value = !selection.length;
  selected.value = selection.map((item) => item);
}

/**执行用例操作 */
function handleRun(row) {
  id.value = row.id
  openManual.value = true;
  title.value = "手工执行";
}

/**查看用例执行历史操作 */
function handleAnalysis(row) {
  id.value = row.id
  openAnalysis.value = true;
  title.value = "结果分析";
}

/**查看用例执行历史操作 */
function handleHistory(row) {
  id.value = row.testcase
  openHistory.value = true;
  title.value = "历史结果";
}

/** 详细按钮操作 */
function handleJobLog(row) {
  open.value = true;
  form.value = row;
}

/** 删除按钮操作 */
function handleDelete(row) {
  ids.value = row.id || ids.value;
  proxy.$modal
    .confirm('是否确认删除执行日志编号为"' + ids.value + '"的数据项?')
    .then(function () {
      return delJobLog(ids.value);
    })
    .then(() => {
      proxy.$modal.msgSuccess("删除成功");
      getList();
    })
    .catch(() => {

    });
}

/** 导出按钮操作 */
function handleExport() {
  proxy.download(
    "tms/joblog/export",
    {
      ids,
    },
    `joblog_${new Date().getTime()}.xlsx`
  );
}

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
}

getList();
</script>
