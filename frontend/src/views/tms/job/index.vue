<template>
  <div class="app-container">
    <!--对象搜索树型列表-->
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="任务名称" prop="name">
        <el-input v-model="queryParams.name" placeholder="请输入任务名称" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="任务分组" prop="group">
        <el-select v-model="queryParams.group" placeholder="请选择任务类型" clearable>
          <el-option v-for="dict in sys_job_group" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item>
      <el-form-item label="任务状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择任务状态" clearable>
          <el-option v-for="dict in sys_job_status" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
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
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['tms:job:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleUpdate"
          v-hasPermi="['tms:job:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['tms:job:remove']">删除</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns"></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table v-loading="loading" :data="jobList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="ID" width="100" align="center" prop="id" v-if="columns[0].visible" sortable />
      <el-table-column label="任务名称" align="center" prop="name" v-if="columns[1].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="任务类型" align="center" prop="type" v-if="columns[2].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_job_type" :value="scope.row.type" />
        </template>
      </el-table-column>
      <el-table-column label="任务分组" align="center" prop="group" v-if="columns[3].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_job_group" :value="scope.row.group" />
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status" v-if="columns[4].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_job_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="执行参数" align="center" prop="params" v-if="columns[5].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="进度" align="center" v-if="columns[6].visible" sortable>
        <template #default="scope">
          <el-progress :percentage="scope.row.percentage" />
        </template>
      </el-table-column>
      <el-table-column label="创建人" align="center" prop="creator_name" v-if="columns[7].visible" sortable
        :show-overflow-tooltip="true" />
      <el-table-column label="创建时间" align="center" prop="create_time" v-if="columns[8].visible" sortable width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>

      <el-table-column label="备注" align="center" prop="remark" v-if="columns[9].visible" :show-overflow-tooltip="true"
        sortable />

      <el-table-column label="操作" align="center" width="200" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-tooltip content="修改" placement="top">
            <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['tms:job:edit']">
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)"
              v-hasPermi="['tms:job:remove']"></el-button>
          </el-tooltip>
          <el-tooltip content="执行" placement="top">
            <el-button link type="primary" icon="CaretRight" @click="handleRun(scope.row)" v-hasPermi="['tms:job:run']">
            </el-button>
          </el-tooltip>
          <el-tooltip content="详情" placement="top">
            <el-button link type="primary" icon="View" @click="handleView(scope.row)" v-hasPermi="['tms:job:detail']">
            </el-button>
          </el-tooltip>
          <el-tooltip content="日志" placement="top">
            <el-button link type="primary" icon="Operation" @click="handleJobLog(scope.row)"
              v-hasPermi="['tms:job:log']"></el-button>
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

    <!-- 任务日志详细 -->
    <el-dialog title="任务详细" v-model="openView" width="700px" append-to-body>
      <el-form :model="form" label-width="120px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="任务编号：">{{ form.id }}</el-form-item>
            <el-form-item label="任务名称：">{{ form.name }}</el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="任务类型：">{{
                jobGroupFormat(form)
            }}</el-form-item>
            <el-form-item label="创建时间：">{{
                form.create_time
            }}</el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="openView = false">关 闭</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="Job">
import {
  listJob,
  getJob,
  delJob,
  addJob,
  updateJob,
  runJob,
} from "@/api/tms/job";
import AuJob from "./components/AuJob"

const router = useRouter();
const { proxy } = getCurrentInstance();
const { sys_job_group, sys_job_status, sys_job_type } =
  proxy.useDict(
    "sys_job_group",
    "sys_job_status",
    "sys_job_type"
  );

const id = ref(null);
const ids = ref([]);
const open = ref(false);
const title = ref("");
const loading = ref(true);
const showSearch = ref(true);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const dateRange = ref([]);
const operType = ref('add')
const jobList = ref([]);
const openView = ref(false);

// 列显隐信息
const columns = ref([
  { key: 0, label: `ID`, visible: true },
  { key: 1, label: `任务名称`, visible: true },
  { key: 2, label: `任务类型`, visible: true },
  { key: 3, label: `任务分组`, visible: true },
  { key: 4, label: `状态`, visible: true },
  { key: 5, label: `执行参数`, visible: false },
  { key: 6, label: `进度`, visible: true },
  { key: 7, label: `创建人`, visible: true },
  { key: 8, label: `创建时间`, visible: true },
  { key: 9, label: `备注`, visible: false },
]);

const data = reactive({
  form: {},
  queryParams: {
    page: 1,
    limit: 10,
    name: undefined,
    group: undefined,
    status: undefined,
  },
});

const { queryParams, form } = toRefs(data);

/** 查询定时任务列表 */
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

/** 任务类型字典翻译 */
function jobGroupFormat(row) {
  return proxy.selectDictLabel(sys_job_group.value, row.group);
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

/** 任务详细信息 */
function handleView(row) {
  getJob(row.id).then((response) => {
    form.value = response.data;
    openView.value = true;
  });
}

/** 任务日志列表查询 */
function handleJobLog(row) {
  if (row.id) {
    router.push({ path: "/tms/log", query: { job: row.id } });
  }
}
/** 新增按钮操作 */
function handleAdd() {
  operType.value = 'add'
  open.value = true;
  title.value = "添加任务";
}
/** 修改按钮操作 */
function handleUpdate(row) {
  id.value = row.id || ids.value;
  operType.value = 'update'
  open.value = true;
  title.value = "修改任务";
}

/** 删除按钮操作 */
function handleDelete(row) {
  const ids = row.id || ids.value;
  proxy.$modal
    .confirm('是否确认删除定时任务编号为"' + ids + '"的数据项?')
    .then(function () {
      return delJob(ids);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => { });
}

/* 立即执行一次 */
function handleRun(row) {
  proxy.$modal
    .confirm('确认要立即执行一次"' + row.name + '"任务吗?')
    .then(function () {
      // refreshTable();
      runJob(row).then(() => {
        // setTimeout(function () {
        //   stopRefreshTable();
        // }, 2000);
      });
    })
    .then(() => {
      proxy.$modal.msgSuccess("执行成功");
    })
    .catch((err) => {
      proxy.$modal.msgError(`执行失败：${err}`);
    });
}

// /** 查询定时任务列表 */
// function refreshList() {
//   listJob(queryParams.value).then((response) => {
//     jobList.value = response.data;
//     total.value = response.total;
//   });
// }
// /** 开始定时更新表格数据 ，间隔3秒*/
// let nIntervId;
// function refreshTable() {
//   if (!nIntervId) {
//     nIntervId = setInterval(refreshList, 2000);
//   }
// }
// /** 取消定时更新表格数据*/
// function stopRefreshTable() {
//   clearInterval(nIntervId);
//   nIntervId = null;
// }

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
}
getList();
</script>

<style scoped>
.progress-container .el-progress--line {
  margin-bottom: 15px;
  width: 10px;
}

.progress-container .el-progress--circle {
  margin-right: 15px;
  width: 1200px;
}
</style>