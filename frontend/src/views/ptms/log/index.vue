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
      <el-form-item label="任务名称" prop="job">
        <el-select v-model="queryParams.job">
          <el-option
            v-for="item in jobOptions"
            :key="item.id"
            :label="item.name"
            :value="item.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="执行状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="请选择执行状态"
          clearable
          style="width: 240px"
        >
          <el-option
            v-for="dict in sys_job_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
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
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['ptms:log:remove']"
          >删除</el-button
        >
      </el-col>
      <right-toolbar
        v-model:showSearch="showSearch"
        @queryTable="getList"
        :columns="columns"
      ></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table
      v-loading="loading"
      :data="jobLogList"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column
        label="任务名称"
        align="center"
        prop="jobName"
        :show-overflow-tooltip="true"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="任务类型"
        align="center"
        prop="jobGroup"
        :show-overflow-tooltip="true"
        v-if="columns[1].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="sys_job_group" :value="scope.row.jobGroup" />
        </template>
      </el-table-column>
      <el-table-column
        label="执行状态"
        align="center"
        prop="status"
        v-if="columns[2].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="sys_job_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column
        label="执行时间"
        align="center"
        prop="createTime"
        width="180"
        v-if="columns[3].visible"
        sortable
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column
        label="结束时间"
        align="center"
        prop="endTime"
        width="180"
        v-if="columns[4].visible"
        sortable
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.endTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column
        label="操作"
        align="center"
        class-name="small-padding fixed-width"
      >
        <template #default="scope">
          <el-tooltip content="删除" placement="top">
            <el-button
              type="text"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['ptms:log:remove']"
            ></el-button>
          </el-tooltip>
          <el-tooltip content="日志详情" placement="top">
            <el-button
              type="text"
              icon="View"
              @click="handleTestLog(scope.row)"
              v-hasPermi="['ptms:log:query']"
            ></el-button>
          </el-tooltip>
          
        </template>
      </el-table-column>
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

<script setup name="JobLog">
import { listJob } from "@/api/ptms/job"
import { listJobLog, delJobLog} from "@/api/ptms/log";

const router = useRouter();
const route = useRoute();
const { proxy } = getCurrentInstance();
const jobLogList = ref([]);
const open = ref(false);
const loading = ref(true);
const showSearch = ref(true);
const ids = ref([]);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const dateRange = ref([]);
const jobOptions = ref([]);

// 列显隐信息
const columns = ref([
  { key: 0, label: `任务名称`, visible: true },
  { key: 1, label: `任务类型`, visible: true },
  { key: 2, label: `执行状态`, visible: true },
  { key: 3, label: `执行时间`, visible: true },
  { key: 4, label: `结束时间`, visible: true },
]);

const data = reactive({
  form: {},
  queryParams: {
    page: 1,
    limit: 10,
    job: route.query.job,
    type: undefined,
    status: undefined,
  },
});

const { queryParams, form, rules } = toRefs(data);
const { sys_job_status, sys_job_group } = proxy.useDict(
  "sys_job_status",
  "sys_job_group"
);

/** 查询协议类型列表 */
function getJobList() {
  listJob().then((response) => {
    jobOptions.value = response.data.rows;
  });
}

/** 查询执行日志列表 */
function getList() {
  loading.value = true;
  listJobLog(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (response) => {
      jobLogList.value = response.data.rows;
      total.value = response.data.total;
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

// 更多操作触发
function handleCommand(command, row) {
  switch (command) {
    case "handleTestLog":
      handleTestLog(row);
      break;
    case "handleDelete":
      handleDelete(row);
      break;
    default:
      break;
  }
}

/** 删除按钮操作 */
function handleDelete(row) {
  const ids = row.id || ids.value;
  proxy.$modal
    .confirm('是否确认删除执行日志编号为"' + ids + '"的数据项?')
    .then(function () {
      return delJobLog(ids);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => {});
}

/** 任务日志列表查询 */
function handleTestLog(row) {
  if (row.id) {
    router.push({
      path: "/ptms/log-testlog/index",
      query: { joblog: row.id },
    });
  }
}

getList();
getJobList();
</script>
