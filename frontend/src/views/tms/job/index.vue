<template>
  <div class="app-container">
    <!--对象搜索树型列表-->
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="模板名称" prop="job">
        <y-select v-model="queryParams.job" placeholder="请选择模板名称"
          :options="queryParams.job ? proxy.initOptions(queryParams.job, queryParams.job_name) : []"
          :getOptions="listJobTemp" />
      </el-form-item>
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
        <el-button type="primary" plain icon="Tools" @click="handleTemplate">模板</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['tms:job:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="info" plain icon="Edit" :disabled="single" @click="handleUpdate"
          v-hasPermi="['tms:job:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="CaretRight" :disabled="single" @click="handleStart"
          v-hasPermi="['tms:job:start']">执行</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="SwitchButton" :disabled="single" @click="handleStop"
          v-hasPermi="['tms:job:stop']">停止</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="WarnTriangleFilled" :disabled="multiple" @click="handleStopAll"
          v-hasPermi="['tms:job:stopAll']">停止所有</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['tms:job:remove']">删除</el-button>
      </el-col>

      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns"></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table v-loading="loading" :data="jobList" @selection-change="handleSelectionChange" border>
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="序号" width="100" align="center" type="index" />
      <el-table-column label="任务编号" width="300" align="center" prop="id" v-if="columns[0].visible" sortable
        :show-overflow-tooltip="true">
        <template #default="scope">
          <router-link :to="'/tms/job-log/index?job=' + scope.row.id" class="link-type">
            <span>{{ scope.row.id }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column label="任务名称" width="300" align="center" prop="name" :show-overflow-tooltip="true"
        v-if="columns[1].visible" sortable />
      <el-table-column label="任务类型" width="100" align="center" prop="type" :show-overflow-tooltip="true"
        v-if="columns[2].visible" sortable>
        <template #default="scope">
          <dict-tag :options="tms_job_type" :value="scope.row.type" />
        </template>
      </el-table-column>
      <el-table-column label="任务分组" align="center" prop="group" :show-overflow-tooltip="true" v-if="columns[3].visible"
        sortable>
        <template #default="scope">
          <dict-tag :options="tms_job_group" :value="scope.row.group" />
        </template>
      </el-table-column>
      <el-table-column label="执行状态" align="center" prop="status" v-if="columns[4].visible" sortable>
        <template #default="scope">
          <dict-tag :options="tms_job_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="执行进度" width="200" align="center" v-if="columns[5].visible" sortable>
        <template #default="scope">
          <el-progress :percentage="scope.row.percentage" />
        </template>
      </el-table-column>

      <el-table-column label="创建时间" align="center" prop="create_time" width="180" v-if="columns[6].visible" sortable>
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="开始时间" align="center" prop="run_time" width="180" v-if="columns[7].visible" sortable>
        <template #default="scope">
          <span>{{ parseTime(scope.row.run_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="结束时间" align="center" prop="finished" width="180" v-if="columns[8].visible" sortable>
        <template #default="scope">
          <span>{{ parseTime(scope.row.finished) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" width="240" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-tooltip content="修改" placement="top">
            <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['tms:job:edit']">
            </el-button>
          </el-tooltip>
          <el-tooltip content="执行" placement="top">
            <el-button :disabled="(scope.row.status == '1') || (scope.row.status == '2')" link type="primary"
              icon="CaretRight" @click="handleStart(scope.row)" v-hasPermi="['tms:job:start']">
            </el-button>
          </el-tooltip>
          <el-tooltip v-if="(scope.row.type == '1')" content="停止" placement="top">
            <el-button link type="primary" icon="SwitchButton" @click="handleStop(scope.row)"
              v-hasPermi="['tms:job:stop']">
            </el-button>
          </el-tooltip>
          <el-tooltip v-if="(scope.row.type == '1')" content="暂停" placement="top">
            <el-button link type="primary" icon="VideoPause" @click="handlePause(scope.row)"
              v-hasPermi="['tms:job:pause']">
            </el-button>
          </el-tooltip>
          <el-tooltip v-if="(scope.row.type == '1')" content="恢复" placement="top">
            <el-button link type="primary" icon="VideoPlay" @click="handleResume(scope.row)"
              v-hasPermi="['tms:job:resume']">
            </el-button>
          </el-tooltip>
          <el-tooltip content="历史" placement="top">
            <el-button link type="primary" icon="ChatLineSquare" @click="handleHistory(scope.row)"
              v-hasPermi="['tms:job:detail']">
            </el-button>
          </el-tooltip>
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

    <!-- 添加或修改对话框 -->
    <au-job :id="id" v-model="open" :title="title" :operType="operType" :getMethod="getJob" :addMethod="addJob"
      :updateMethod="updateJob" @submited="submited" @close="open = false">
    </au-job>
  </div>
</template>

<script setup name="Job">

import { listJobTemp } from "@/api/tms/job/temp";
import { getJob, addJob, updateJob, startJob, stopJob, stopJobAll, pauseJob, resumeJob, listJob, delJob, multipleDelJob } from "@/api/tms/job";
import AuJob from "./components/AuJob"

const router = useRouter();
const route = useRoute();
const { proxy } = getCurrentInstance();
const { tms_job_status, tms_job_type, tms_job_group } = proxy.useDict(
  "tms_job_status",
  "tms_job_type",
  "tms_job_group"
);

const id = ref(null);
const ids = ref([]);
const open = ref(false);
const title = ref("");
const total = ref(0);
const loading = ref(true);
const showSearch = ref(true);
const single = ref(true);
const multiple = ref(true);
const dateRange = ref([]);
const operType = ref('add')
const jobList = ref([]);

// 列显隐信息
const columns = ref([
  { key: 0, label: `任务编号`, visible: true },
  { key: 1, label: `任务名称`, visible: true },
  { key: 2, label: `任务类型`, visible: true },
  { key: 3, label: `任务分组`, visible: true },
  { key: 4, label: `执行状态`, visible: true },
  { key: 5, label: `执行进度`, visible: true },
  { key: 6, label: `创建时间`, visible: true },
  { key: 7, label: `开始时间`, visible: true },
  { key: 8, label: `结束时间`, visible: true },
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
  listJob(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (response) => {
      jobList.value = response.data;
      total.value = response.total;
      loading.value = false;
    }
  );
}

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

/** 新增按钮操作 */
function handleAdd() {
  operType.value = 'add'
  open.value = true;
  title.value = "添加任务";
};

/** 修改按钮操作 */
function handleUpdate(row) {
  id.value = row.id || ids.value;
  operType.value = 'update'
  open.value = true;
  title.value = "修改任务";
};

/** 开始执行*/
function handleStart(row) {
  let iDs = row.id || ids.value;
  proxy.$modal
    .confirm('确认要开始执行"' + iDs + '"任务吗?')
    .then(function () {
      startJob(iDs).then(() => {
        proxy.$modal.msgSuccess("任务已开始执行");
      })
    })
};

/** 停止执行*/
function handleStop(row) {
  let iDs = row.id || ids.value;
  proxy.$modal
    .confirm('确认要停止执行"' + iDs + '"任务吗?')
    .then(function () {
      stopJob(iDs).then(() => {
        proxy.$modal.msgSuccess("任务已停止执行");
      })
    })
};

/** 停止所有任务执行*/
function handleStopAll() {
  proxy.$modal
    .confirm('确认要停止所有正在执行的任务吗?')
    .then(function () {
      stopJobAll().then(() => {
        proxy.$modal.msgSuccess("所有任务已停止执行");
      })
    })
};

/** 暂停执行*/
function handlePause(row) {
  let iDs = row.id || ids.value;
  proxy.$modal
    .confirm('确认要暂停"' + iDs + '"任务吗?')
    .then(function () {
      pauseJob(iDs).then(() => {
        proxy.$modal.msgSuccess("任务已暂停");
      })
    })
};

/** 恢复执行*/
function handleResume(row) {
  let iDs = row.id || ids.value;
  proxy.$modal
    .confirm('确认要恢复执行"' + iDs + '"任务吗?')
    .then(function () {
      resumeJob(iDs).then(() => {
        proxy.$modal.msgSuccess("任务已恢复执行");
      })
    })
};

/** 删除按钮操作 */
function handleDelete(row) {
  let iDs = row.id || ids.value;
  proxy.$modal
    .confirm('是否确认删除定时任务编号为"' + iDs + '"的数据项?')
    .then(function () {
      return delJob(iDs);
    })
    .then(() => {
      proxy.$modal.msgSuccess("删除成功");
      getList();
    })
    .catch(() => {
      proxy.$modal.msgSuccess("删除失败");
    });
}

function handleTemplate() {
  router.push({ path: "/tms/job-temp/index" });
};

/** 任务日志列表查询 */
function handleHistory(row) {
  if (row.id) {
    router.push({
      path: "/tms/job-execution/index",
      query: { job: row.id },
    });
  }
};

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
}
getList();
</script>
