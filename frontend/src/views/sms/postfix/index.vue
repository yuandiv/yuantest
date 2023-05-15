<template>
  <div class="app-container">
    <!--对象搜索-->
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="产品名称" prop="product">
        <y-select v-model="queryParams.product" placeholder="请选择产品名称" :getOptions="listProduct" />
      </el-form-item>
      <el-form-item label="协议名称" prop="protocol">
        <y-select v-model="queryParams.protocol" placeholder="请选择协议名称" :getOptions="listProtocolType" />
      </el-form-item>
      <el-form-item label="字段名称" prop="field">
        <y-select v-model="queryParams.field" placeholder="请选择字段名称" :getOptions="listProtocolField" />
      </el-form-item>
      <el-form-item label="用例编号" prop="number">
        <el-input v-model="queryParams.number" placeholder="请输入用例编号" clearable style="width: 240px"
          @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="用例名称" prop="name">
        <el-input v-model="queryParams.name" placeholder="请输入用例名称" clearable style="width: 240px"
          @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="用例状态" clearable style="width: 240px">
          <el-option v-for="dict in sys_normal_disable" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item>
      <el-form-item label="创建时间" style="width: 308px">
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
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['sms:testcase:add']">新增
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleEdit"
          v-hasPermi="['sms:postfix:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['sms:postfix:delete']">删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Upload" @click="handleImport" v-hasPermi="['sms:postfix:import']">导入
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <export :url="'sms/postfix/export/'" :filename="'postfix_case'" v-hasPermi="['sms:postfix:export']" />
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns" />
    </el-row>

    <!--对象列表-->
    <el-table v-loading="loading" row-key="id" :data="typeList" @selection-change="handleSelectionChange" border>
      <el-table-column type="selection" width="50" align="center" reserve-selection />
      <el-table-column label="序号" width="100" align="center" type="index">
        <template #default="scope">
          {{ scope.$index + (queryParams.page - 1) * queryParams.limit + 1 }}
        </template>
      </el-table-column>
      <el-table-column label="用例编号" align="center" prop="name" v-if="columns[0].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="用例名称" align="center" prop="status" v-if="columns[1].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="产品名称" align="center" prop="product.label" v-if="columns[2].visible"
        :show-overflow-tooltip="true" sortable />
      <el-table-column label="协议名称" align="center" prop="protocol.label" v-if="columns[3].visible"
        :show-overflow-tooltip="true" sortable />
      <el-table-column label="字段名称" align="center" prop="field.label" v-if="columns[4].visible"
        :show-overflow-tooltip="true" sortable />
      <el-table-column label="样本数据" align="center" prop="pcap" v-if="columns[5].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="样本规则" align="center" prop="rule" v-if="columns[6].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="期望值" align="center" prop="expect" v-if="columns[7].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="状态" align="center" prop="status" v-if="columns[8].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" v-if="columns[9].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="创建时间" align="center" prop="create_time" v-if="columns[10].visible" sortable width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" fixed="right" width="150" align="center">
        <template #default="scope">
          <el-tooltip content="修改" placement="top">
            <el-button link type="primary" icon="Edit" @click="handleEdit(scope.row)" v-hasPermi="['sms:postfix:edit']" />
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)"
              v-hasPermi="['sms:postfix:delete']" />
          </el-tooltip>
        </template>
      </el-table-column>
    </el-table>

    <!--列表分页-->
    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.page" v-model:limit="queryParams.limit"
      @pagination="getList" />

    <!-- 添加或修改对话框 -->
    <au-case :id="id" v-model="open" :title="title" :operType="operType" :getMethod="getPostfix" :addMethod="addPostfix"
      :updateMethod="updatePostfix" @submited="submited" @close="open = false">
    </au-case>

    <!-- 导入对话框-->
    <import :upload="upload" @submited="submited" />

  </div>
</template>

<script setup name="CaseList">
import {
  listPostfix,
  getPostfix,
  delPostfix,
  addPostfix,
  updatePostfix,
} from "@/api/sms/postfix";
import { listProduct } from "@/api/pms/product";
import { listProtocolType } from "@/api/sms/protocol/type";
import { listProtocolField } from "@/api/sms/protocol/field";
import AuCase from "./components/AuCase";

const { proxy } = getCurrentInstance();
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");

const id = ref(null);
const ids = ref([]);
const idsn = ref([]);
const open = ref(false);
const title = ref("");
const loading = ref(false);
const operType = ref("add");
const showSearch = ref(false);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const typeList = ref([]);
const dateRange = ref([]);

/*** 导入参数 */
const upload = reactive({
  // 是否显示弹出层
  open: false,
  // 弹出层标题
  title: "",
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/sms/postfix/import/",
});

// 列显隐信息
const columns = ref([
  { key: 0, label: `用例编号`, visible: true },
  { key: 1, label: `用例名称`, visible: true },
  { key: 2, label: `产品名称`, visible: true },
  { key: 3, label: `协议名称`, visible: true },
  { key: 4, label: `字段名称`, visible: true },
  { key: 5, label: `样本数据`, visible: false },
  { key: 6, label: `样本规则`, visible: false },
  { key: 7, label: `期望值`, visible: true },
  { key: 8, label: `状态`, visible: true },
  { key: 9, label: `备注`, visible: false },
  { key: 10, label: `创建时间`, visible: true },
]);

const data = reactive({
  queryParams: {
    product: undefined,
    protocol: undefined,
    number: undefined,
    name: undefined,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

/** 查询用例列表 */
function getList() {
  loading.value = true;
  listPostfix(proxy.addDateRange(queryParams.value, dateRange.value)).then((res) => {
    typeList.value = res.data;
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
}

/** 修改按钮操作 */
function handleEdit(row) {
  id.value = row.id || ids.value;
  operType.value = "update";
  open.value = true;
  title.value = "修改用例";
};

/** 删除按钮操作 */
function handleDelete(row) {
  ids.value = row.id || ids.value;
  idsn.value = row.name || idsn.value;
  proxy.$modal
    .confirm('是否确认删除用例名称为"' + idsn.value + '"的数据项？')
    .then(function () {
      return delPostfix(ids.value);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => { });
};

/** 导入按钮操作 */
function handleImport() {
  upload.title = "用例导入";
  upload.open = true;
};

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
};

/** Expose方法 */
defineExpose({
  handleQuery,
});

getList();
</script>
