<template>
  <div class="app-container">
    <!--对象搜索树型列表-->
    <el-form :model="queryParams" ref="queryRef" :inline="true    " v-show="showSearch" label-width="68px">
      <el-form-item label="任务名称" prop="job">
        <y-select v-model="q    ueryParams.job" placeholder="请选择任务名称"
          :options="queryParams.job ? proxy.initOptions(queryParams.job, queryParams.job_name) : []"
          :getOptions="listJ    ob" />
      </el-form-item>
      <el-form-item label="执行状态" prop="status">
        <y-select v-model="queryParams.status" placeholder="请选择执行状态" :options="    sys_job_status" />
      </el-form-item>
      <el-form-item label="执行时间" style="width: 308px">
        <el-date-picker v-model="dateRang    e" value-format="YYYY-MM-DD" type="daterange" range-separator="-"
          start-placeholder="开始日期" end-placeholder="结束日期"></el-date-picker>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQue    ry">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!--对象操作-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="    handleDelete"
          v-hasPermi="['tms:log:remove']">删除</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="show  Se  arch" @queryTable="ge  tList" :columns="c  olum  ns"></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table v-loading="loa  ding" :data="jobLogList" @selection-change="handleSelectionChange" border>
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="序号" width="100" align="center" type="index" />
      <el-table-column label="日志编号" width="180" align="center" prop="number" v-if="co  lumn  s[0].vis  ib  le" sortable
        :show-overflow-tooltip="true  ">
        <template #default="sco  pe">
          <router-link :to="'/tms/log-testlog/index?joblog=' + scope.row.id" class="link-type">
            <span>{{ scope.row.number }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column label="任务名称" align="center" prop="jobName" :show-overflow-tooltip="true"
        v-if="columns[0].visible" sortable />
      <el-table-column label="任务类型" align="center" prop="jobType" :show-overflow-tooltip="  true"
        v-if="columns  [1].visible" sortable>
        <template #default="scope">
          <dict-tag :options="tms  _job_type" :value="scope.r  ow.jobType" />
        </template>
      </el-table-column>
      <el-table-column label="任务分组" align="center" prop="jobGroup" :show-overflow-tooltip="true  "
        v-if="columns[1].visible" sortable>
        <template #default="scope">
          <dict-tag :options="tms_job_group" :value="scope.row.jobGroup" />
        </template>
      </el-table-column>
      <el-table-column label="执行状态" align="center" prop="status" v-if="column  s[2].visible" sortable>
        <template #default="s  cope">
          <dict-tag :options="sy  s_job_status" :value="scope.row.stat  us" />
        </template>
      </el-table-column>
      <el-table-column label="创建时间" align="center" prop="create_time" width="180" v-if="  columns[3]  .visible" sortable>
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="结束时间" align="center" prop="endTime" width="180" v-if="colum  ns[4].visible" sortable>
        <template #default="scope">
          <span>{{ parseTime(scope.row.endTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-tooltip content="详情" placement="top">
            <el-button link type="primary" icon="View" @click="  handleTestLog(scope.row)"
              v-hasPermi="[  'tms:l  og:query']  ">
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)"
              v-hasPermi="['tms:log  :remove']"></el-button>
          </el-tooltip>
        </template>
      </el-table-column>
    </el-table>

    <!--列表分页-->
    <pagination v-show="t  otal >   0" :total="total" v-model:page="q  ueryParam    s.page"
      v-model:limit="q  ueryPa  rams.limit" @pagination="g  etLi  st" />
  </div>
</template>

<script setup name="JobLog">

import { listJob } from "@/api/tms/job";
import { listJobLog, delJobLog, multipleDelJobLog } from "@/api/tms/log";

const router = useRouter();
const route = useRoute();
const { proxy } = getCurrentInstance();
const { sys_job_status, tms_job_type, tms_job_group } = proxy.useDict(
  "sys_job_status",
  "tms_job_type",
  "tms_job_group"
);

const ids = ref([]);
const total = ref(0);
const loading = ref(true);
const showSearch = ref(true);
const single = ref(true);
const multiple = ref(true);
const dateRange = ref([]);
const jobLogList = ref([]);

// 列显隐信息
const columns = ref([
  { key: 0, label: `任务名称`, visible: true },
  { key: 1, label: `任务分组`, visible: true },
  { key: 2, label: `执行状态`, visible: true },
  { key: 3, label: `执行时间`, visible: true },
  { key: 4, label: `结束时间`, visible: true },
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
  listJobLog(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (response) => {
      jobLogList.value = response.data;
      total.value = response.total;
      loading.value = false;
    }
  );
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
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** 删除按钮操作 */
function handleDelete(row) {
  const iDs = row.id || ids.value;
  proxy.$modal
    .confirm('是否确认删除执行日志序号为"' + iDs + '"的数据项?')
    .then(function () {
      typeof iDs == "number" ? delJobLog(iDs) : multipleDelJobLog({ "keys": iDs })
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => {
      proxy.$modal.msgSuccess("删除失败");
    });
}

/** 任务日志列表查询 */
function handleTestLog(row) {
  if (row.id) {
    router.push({
      path: "/tms/log-testlog/index",
      query: { joblog: row.id },
    });
  }
}

getList();
</script>
