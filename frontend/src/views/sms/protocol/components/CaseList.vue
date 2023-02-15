<template>
  <div>
    <!--对象搜索-->
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="80px">
      <el-form-item label="用例名称" prop="name">
        <el-input v-model="queryParams.name" placeholder="请输入用例名称" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="协议名称" prop="protocol">
        <y-select v-model="queryParams.module" placeholder="请选择协议名称" :getOptions="listType" :params="queryParams" />
      </el-form-item>
      <el-form-item label="字段名称" prop="field">
        <y-select v-model="queryParams.field" placeholder="请选择字段名称" :getOptions="listField" :params="queryParams" />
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
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['sms:protocol:add']">新增
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Files" @click="handleProtocolType"
          v-hasPermi="['sms:protocol:test']">协议</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Smoking" @click="handleRunner"
          v-hasPermi="['sms:protocol:test']">测试</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleEdit"
          v-hasPermi="['sms:protocol:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['sms:protocol:delete']">删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Upload" @click="handleImport" v-hasPermi="['sms:protocol:import']">导入
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Download" @click="handleExport" v-hasPermi="['sms:protocol:export']">
          导出
        </el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns" />
    </el-row>

    <!--对象列表-->
    <el-table v-loading="loading" row-key="id" :data="testList" @selection-change="handleSelectionChange" border
      highlight-current-row>
      <el-table-column type="selection" width="50" align="center" reserve-selection />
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
      <el-table-column label="创建时间" align="center" prop="create_time" v-if="columns[7].visible" sortable width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" width="150" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleEdit(scope.row)" v-hasPermi="['sms:protocase:edit']">
            修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)"
            v-hasPermi="['sms:protocase:delete']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!--列表分页-->
    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.page" v-model:limit="queryParams.limit"
      @pagination="getList" />

    <!-- 添加或修改对话框 -->
    <au-case :id="id" v-model="open" :title="title" :operType="operType" :getMethod="getTest" :addMethod="addTest"
      :updateMethod="updateTest" @submited="submited" @close="open = false" />

    <!-- 测试话框 -->
    <runner v-model="openRunner" :title="title" @close="openRunner = false" />

    <!-- 导入对话框-->
    <y-import :upload="upload" @submited="submited" />
  </div>
</template>

<script setup name="ProtocolList">
import { listType } from "@/api/sms/protocol/type";
import { listField } from "@/api/sms/protocol/field";
import {
  listTest,
  getTest,
  delTest,
  addTest,
  updateTest,
} from "@/api/sms/protocol/test";
import AuCase from "./AuCase"
import Runner from "./Runner"

const router = useRouter();
const { proxy } = getCurrentInstance();
const { sms_protocase_type, sys_normal_disable } = proxy.useDict(
  "sms_protocase_type",
  "sys_normal_disable"
);

const id = ref(null);
const ids = ref([]);
const idsn = ref([]);
const open = ref(false);
const openRunner = ref(false);
const title = ref("");
const loading = ref(false);
const operType = ref("add");
const showSearch = ref(false);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const testList = ref([]);
const dateRange = ref([]);

/*** 导入参数 */
const upload = reactive({
  // 是否显示弹出层
  open: false,
  // 弹出层标题
  title: "",
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/sms/protocol/type/import",
});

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
function handleSelectionChange(selection) {
  ids.value = selection.map((item) => item.id);
  idsn.value = selection.map((item) => item.name);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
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

/** 新增按钮操作 */
function handleAdd() {
  operType.value = "add";
  open.value = true;
  title.value = "添加用例";
};

/** 协议按钮操作 */
function handleProtocolType() {
  router.push("/sms/protocol-type/index");
};

/** 测试按钮操作 */
function handleRunner() {
  openRunner.value = true;
  title.value = "协议测试";
};


/** 修改按钮操作 */
function handleEdit(row) {
  id.value = row.id || ids.value;
  operType.value = "update";
  open.value = true;
  title.value = "修改用例";
};

/** 导入按钮操作 */
function handleImport() {
  upload.title = "用例导入";
  upload.open = true;
};

/** 导出按钮操作 */
function handleExport() {
  proxy.download(
    "sms/protocol/test/export",
    {
      ids,
    },
    `prototest_data_${new Date().getTime()}.xlsx`
  );
};

/** 删除按钮操作 */
function handleDelete(row) {
  ids.value = row.id || ids.value;
  idsn.value = row.name || idsn.value;
  proxy.$modal
    .confirm('是否确认删除用例名称为"' + idsn.value + '"的数据项？')
    .then(function () {
      return delTest(ids.value);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => { });
};

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
};

/** Expose方法 */
defineExpose({
  handleQuery,
});

</script>
