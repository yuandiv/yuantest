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
      <el-form-item label="主机地址" prop="host">
        <el-input
          v-model="queryParams.host"
          placeholder="请输入主机地址"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="日志主题" prop="title">
        <el-input
          v-model="queryParams.title"
          placeholder="请输入日志主题"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="日志详情" prop="message">
        <el-input
          v-model="queryParams.message"
          placeholder="请输入日志详情"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="日志状态" prop="status">
        <y-select
          v-model="queryParams.status"
          placeholder="请选择日志状态"
          :options="oms_hawkeye_status"
          clearable
        />
      </el-form-item>
      <el-form-item label="分析结论" prop="analysis">
        <y-select
          v-model="queryParams.analysis"
          placeholder="请选择分析结论"
          :options="oms_hawkeye_analysis"
          clearable
        />
      </el-form-item>
      <el-form-item label="备注" prop="remark">
        <el-input
          v-model="queryParams.remark"
          placeholder="请输入备注"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="上报时间" style="width: 308px">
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
          type="primary"
          plain
          icon="Odometer"
          @click="handleHawkeyeJob"
          v-hasPermi="['oms:hawkeyeJob:list']"
          >任务
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Check"
          @click="handleHawkeyeAnalysis"
          v-hasPermi="['oms:hawkeyeJob:analysis']"
          :disabled="isEmpty(selectedLogs)"
          >分析
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['oms:hawkeye:delete']"
          >删除
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          @click="handleClean"
          v-hasPermi="['oms:hawkeye:delete']"
          >清空</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <y-export
          :url="'oms/hawkeye/export/'"
          :ids="ids"
          :filename="'hawkeye_data'"
          v-hasPermi="['oms:hawkeye:export']"
        />
      </el-col>
      <y-right-toolbar
        v-model:showSearch="showSearch"
        @queryTable="getList"
        :columns="columns"
      />
    </el-row>

    <!--对象列表-->
    <el-table
      ref="tableRef"
      v-loading="loading"
      row-key="id"
      :data="hawkeyeList"
      @selection-change="handleSelectionChange"
      border
    >
      <el-table-column
        type="selection"
        width="55"
        align="center"
        reserve-selection
      />
      <el-table-column label="序号" width="100" align="center" type="index">
        <template #default="scope">
          {{ scope.$index + (queryParams.page - 1) * queryParams.limit + 1 }}
        </template>
      </el-table-column>
      <el-table-column
        label="上报时间"
        align="center"
        prop="create_time"
        v-if="columns[0].visible"
        sortable
        width="160"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column
        label="主机地址"
        align="center"
        prop="host"
        v-if="columns[1].visible"
        sortable
        width="120"
      />
      <el-table-column
        label="日志主题"
        align="center"
        prop="title"
        v-if="columns[2].visible"
        sortable
        width="120"
      />
      <el-table-column
        label="日志详情"
        prop="message"
        v-if="columns[3].visible"
        sortable
        min-width="650"
      />
      <el-table-column
        label="日志状态"
        align="center"
        prop="status"
        v-if="columns[4].visible"
        sortable
        width="110"
      >
        <template #default="scope">
          <y-dict-tag :options="oms_hawkeye_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column
        label="分析结论"
        align="center"
        prop="analysis"
        v-if="columns[5].visible"
        sortable
        width="110"
      >
        <template #default="scope">
          <y-dict-tag
            :options="oms_hawkeye_analysis"
            :value="scope.row.analysis"
          />
        </template>
      </el-table-column>
      <el-table-column
        label="备注"
        align="center"
        prop="remark"
        v-if="columns[6].visible"
        sortable
        min-width="180"
      />
      <el-table-column label="操作" fixed="right" align="center" width="100">
        <template #default="scope">
          <el-tooltip content="分析" placement="top">
            <el-button
              link
              type="primary"
              icon="Check"
              @click="handleHawkeyeAnalysis(scope.row)"
              v-hasPermi="['oms:hawkeye:analysis']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              link
              type="primary"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['oms:hawkeye:delete']"
            >
            </el-button>
          </el-tooltip>
        </template>
      </el-table-column>
    </el-table>

    <!--列表分页-->
    <y-pagination
      v-show="total > 0"
      :total="total"
      v-model:page="queryParams.page"
      v-model:limit="queryParams.limit"
      @pagination="getList"
    />

    <!-- 监控日志分析对话框 -->
    <analysis
      :data="selectedLogs"
      v-model="openAnalysis"
      :title="title"
      :updateMethod="updateHawkeye"
      @submited="submited"
      @close="openAnalysis = false"
    >
    </analysis>

    <!-- 导入对话框-->
    <y-import :upload="upload" @submited="submited" />
  </div>
</template>

<script setup name="HawkeyeManager">
import { isEmpty } from "@/utils/validate";
import {
  listHawkeye,
  getHawkeye,
  delHawkeye,
  addHawkeye,
  updateHawkeye,
} from "@/api/oms/hawkeye/index.js";
import Analysis from "./components/Analysis";

const router = useRouter();
const { proxy } = getCurrentInstance();
const { oms_hawkeye_status, oms_hawkeye_analysis } = proxy.useDict(
  "oms_hawkeye_status",
  "oms_hawkeye_analysis"
);

const id = ref(null);
const ids = ref([]);
const ips = ref([]);
const open = ref(false);
const title = ref("");
const total = ref(0);
const single = ref(true);
const loading = ref(true);
const multiple = ref(true);
const dateRange = ref([]);
const showSearch = ref(false);
const hawkeyeList = ref([]);
const selectedLogs = ref([]);
const openAnalysis = ref(false);

/*** 导入参数 */
const upload = reactive({
  // 是否显示弹出层
  open: false,
  // 弹出层标题
  title: "",
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/oms/hawkeye/import/",
});

const columns = ref([
  { key: 0, label: `上报时间`, visible: true },
  { key: 1, label: `主机地址`, visible: true },
  { key: 2, label: `日志主题`, visible: true },
  { key: 3, label: `日志详情`, visible: true },
  { key: 4, label: `分析状态`, visible: true },
  { key: 5, label: `分析结论`, visible: true },
  { key: 6, label: `备注`, visible: true },
]);

const data = reactive({
  queryParams: {
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

/** 查询列表 */
function getList() {
  loading.value = true;
  listHawkeye(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (response) => {
      hawkeyeList.value = response.data;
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

/** 多选框选中数据 */
function handleSelectionChange(selection) {
  ids.value = selection.map((item) => item.id);
  ips.value = selection.map((item) => item.host.ip);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
  selectedLogs.value = selection.filter((item) => item.status === "0");
}

/** 监控任务按钮操作 */
function handleHawkeyeJob() {
  router.push("/oms/hawkeye-job/index");
}

/** 监控任务按钮操作 */
function handleHawkeyeAnalysis(row) {
  selectedLogs.value = [row];
  id.value = row.id;
  openAnalysis.value = true;
  title.value = "日志分析";
}

/** 删除按钮操作 */
async function handleDelete(row) {
  try {
    if (row.id) {
      await proxy.$modal.confirm(`确认是否删除 "${row.name}" ？`);
    } else {
      await proxy.$modal.confirm("确认是否删除所有已勾选信息？");
    }
    ids.value = row.id ? [row.id] : ids.value;
    await delHawkeye(ids.value);
    proxy.$modal.msgSuccess("删除成功");
    proxy.$refs.tableRef.clearSelection();
    getList();
  } catch (error) {
    console.error(error);
  }
}

/** 清空按钮操作 */
function handleClean() {
  proxy.$modal
    .confirm("是否确认清空所有鹰眼监控日志?")
    .then(function () {
      return cleanHawkeye();
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("清空成功");
    })
    .catch(() => {});
}

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
  proxy.$refs.tableRef.clearSelection();
}

onMounted(() => {
  getList();
});
</script>
