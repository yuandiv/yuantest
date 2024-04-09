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
      <el-form-item label="设备名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入设备名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>

      <el-form-item label="设备IP" prop="ip">
        <el-input
          v-model="queryParams.ip"
          placeholder="请输入设备IP"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="设备状态" prop="status">
        <y-select
          v-model="queryParams.status"
          placeholder="请选择设备状态"
          :options="sys_enable_disable"
          clearable
        />
      </el-form-item>

      <el-form-item label="创建时间" style="width: 308px">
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
          icon="Plus"
          @click="handleAdd"
          v-hasPermi="['oms:device:add']"
          >新增
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleEdit"
          v-hasPermi="['oms:device:edit']"
          >修改</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['oms:device:delete']"
          >删除</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Upload"
          @click="handleImport"
          v-hasPermi="['oms:device:import']"
          >导入
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <y-export
          :url="'oms/device/export/'"
          :ids="ids"
          :filename="'device_data'"
          v-hasPermi="['oms:device:export']"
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
      v-loading="loading"
      row-key="id"
      :data="deviceList"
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
        label="设备编号"
        width="300"
        align="center"
        prop="id"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="设备名称"
        align="center"
        prop="name"
        v-if="columns[1].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="设备IP"
        align="center"
        prop="ip"
        v-if="columns[2].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="操作系统"
        align="center"
        prop="os"
        v-if="columns[3].visible"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="oms_oper_system" :value="scope.row.os" />
        </template>
      </el-table-column>
      <el-table-column
        label="设备类型"
        align="center"
        prop="type"
        v-if="columns[4].visible"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="oms_device_type" :value="scope.row.type" />
        </template>
      </el-table-column>
      <el-table-column
        label="状态"
        align="center"
        prop="status"
        v-if="columns[5].visible"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="sys_enable_disable" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column
        label="创建时间"
        align="center"
        prop="create_time"
        v-if="columns[6].visible"
        sortable
        width="160"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>

      <el-table-column label="操作" fixed="right" align="center" width="200">
        <template #default="scope">
          <el-tooltip content="修改" placement="top">
            <el-button
              link
              type="primary"
              icon="Edit"
              @click="handleEdit(scope.row)"
              v-hasPermi="['oms:device:edit']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              link
              type="primary"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['oms:device:delete']"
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

    <!-- 添加或修改设备对话框 -->
    <au-device
      :id="id"
      v-model="open"
      :title="title"
      :operate="operate"
      :getMethod="getDevice"
      :addMethod="addDevice"
      :updateMethod="updateDevice"
      @submited="submited"
      @close="open = false"
    >
    </au-device>

    <!-- 导入对话框-->
    <y-import :upload="upload" @submited="submited" />
  </div>
</template>

<script setup name="DeviceManager">
import {
  listDevice,
  getDevice,
  delDevice,
  addDevice,
  updateDevice,
} from "@/api/oms/device";
import AuDevice from "./components/AuDevice";

const { proxy } = getCurrentInstance();
const { sys_enable_disable, oms_oper_system, oms_device_type } = proxy.useDict(
  "sys_enable_disable",
  "oms_oper_system",
  "oms_device_type"
);

const id = ref(null);
const ids = ref([]);
const idsn = ref([]);
const open = ref(false);
const title = ref("");
const total = ref(0);
const single = ref(true);
const loading = ref(true);
const multiple = ref(true);
const dateRange = ref([]);
const showSearch = ref(false);
const deviceList = ref([]);
const operate = ref("add");

/*** 导入参数 */
const upload = reactive({
  // 是否显示弹出层
  open: false,
  // 弹出层标题
  title: "",
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/oms/device/import/",
});

const columns = ref([
  { key: 0, label: `设备编号`, visible: false },
  { key: 1, label: `设备名称`, visible: true },
  { key: 2, label: `设备IP`, visible: true },
  { key: 3, label: `操作系统`, visible: true },
  { key: 4, label: `登录类型`, visible: true },
  { key: 5, label: `状态`, visible: true },
  { key: 6, label: `创建时间`, visible: true },
]);

const data = reactive({
  queryParams: {
    name: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

/** 查询列表 */
function getList() {
  loading.value = true;
  listDevice(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (response) => {
      deviceList.value = response.data;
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
  idsn.value = selection.map((item) => item.name);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** 新增按钮操作 */
function handleAdd() {
  operate.value = "add";
  open.value = true;
  title.value = "添加设备";
}

/** 修改按钮操作 */
function handleEdit(row) {
  id.value = row.id || ids.value;
  operate.value = "update";
  open.value = true;
  title.value = "修改设备";
}

/** 导入按钮操作 */
function handleImport() {
  upload.title = "用例导入";
  upload.open = true;
}

/** 删除按钮操作 */
function handleDelete(row) {
  ids.value = row.id || ids.value;
  idsn.value = row.name || idsn.value;
  proxy.$modal
    .confirm('是否确认删除设备名称为"' + idsn.value + '"的数据项?')
    .then(() => {
      return delDevice(ids.value);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => {});
}

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
}

getList();
</script>
