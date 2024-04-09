<template>
  <div class="app-container">
    <!--对象搜索-->
    <el-form
      :model="queryParams"
      ref="queryRef"
      :inline="true"
      v-show="showSearch"
      label-width="80px"
    >
      <el-form-item label="字段名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入字段名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="字段描述" prop="desc">
        <el-input
          v-model="queryParams.desc"
          placeholder="请输入字段描述"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="字段别名" prop="sdx">
        <el-input
          v-model="queryParams.sdx"
          placeholder="请输入字段别名"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="是否解析" prop="isjx">
        <y-select
          v-model="queryParams.isjx"
          placeholder="是否解析"
          :options="sys_yes_no"
        />
      </el-form-item>
      <el-form-item label="是否通联" prop="istl">
        <y-select
          v-model="queryParams.istl"
          placeholder="是否通联"
          :options="sys_yes_no"
        />
      </el-form-item>
      <el-form-item label="是否筛选" prop="issx">
        <y-select
          v-model="queryParams.issx"
          placeholder="是否筛选"
          :options="sys_yes_no"
        />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <y-select
          v-model="queryParams.status"
          placeholder="字段状态"
          :options="sys_enable_disable"
        />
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
        <el-button type="primary" plain icon="Back" @click="handleBack"
          >返回</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Plus"
          @click="handleAdd"
          v-hasPermi="['rms:protocol:add']"
          >新增</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleEdit"
          v-hasPermi="['rms:protocol:edit']"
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
          v-hasPermi="['rms:protocol:delete']"
          >删除</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Upload"
          @click="handleImport"
          v-hasPermi="['rms:protocol:import']"
          >导入
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <y-export
          :url="'rms/protocol/field/export/'"
          :ids="ids"
          :filename="'protocol_field'"
          v-hasPermi="['rms:protocol:export']"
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
      :data="fieldList"
      @selection-change="handleSelectionChange"
      border
    >
      <el-table-column
        type="selection"
        width="50"
        align="center"
        reserve-selection
      />
      <el-table-column label="序号" width="100" align="center" type="index">
        <template #default="scope">
          {{ scope.$index + (queryParams.page - 1) * queryParams.limit + 1 }}
        </template>
      </el-table-column>
      <el-table-column
        label="产品名称"
        align="center"
        prop="product.label"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="协议名称"
        align="center"
        prop="protocol.label"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="字段名称"
        align="center"
        prop="name"
        v-if="columns[1].visible"
        sortable
      />
      <el-table-column
        label="字段描述"
        align="center"
        prop="desc"
        v-if="columns[2].visible"
        sortable
      />
      <el-table-column
        label="字段别名"
        align="center"
        prop="sdx"
        v-if="columns[3].visible"
        sortable
      />
      <el-table-column
        label="字段类型"
        align="center"
        prop="type"
        v-if="columns[4].visible"
        sortable
      />
      <el-table-column
        label="字段长度"
        align="center"
        prop="length"
        v-if="columns[5].visible"
        sortable
      />
      <el-table-column
        label="过滤条件"
        align="center"
        prop="tshark"
        v-if="columns[6].visible"
        sortable
      />
      <el-table-column
        label="是否解析"
        align="center"
        prop="isjx"
        v-if="columns[7].visible"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="sys_yes_no" :value="scope.row.isjx" />
        </template>
      </el-table-column>
      <el-table-column
        label="是否通联"
        align="center"
        prop="istl"
        v-if="columns[8].visible"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="sys_yes_no" :value="scope.row.istl" />
        </template>
      </el-table-column>
      <el-table-column
        label="是否筛选"
        align="center"
        prop="issx"
        v-if="columns[9].visible"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="sys_yes_no" :value="scope.row.issx" />
        </template>
      </el-table-column>
      <el-table-column
        label="状态"
        align="center"
        prop="status"
        v-if="columns[10].visible"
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
        v-if="columns[11].visible"
        sortable
        width="160"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" fixed="right" align="center" width="150">
        <template #default="scope">
          <el-button
            link
            type="primary"
            icon="Edit"
            @click="handleEdit(scope.row)"
            v-hasPermi="['rms:protocol:edit']"
          >
            修改</el-button
          >
          <el-button
            link
            type="primary"
            icon="Delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['rms:protocol:delete']"
            >删除</el-button
          >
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

    <!-- 添加或修改对话框 -->
    <au-field
      :id="id"
      v-model="open"
      :title="title"
      :operate="operate"
      :getMethod="getProtocolField"
      :addMethod="addProtocolField"
      :updateMethod="updateProtocolField"
      @submited="submited"
      @close="open = false"
    >
    </au-field>

    <!-- 导入对话框-->
    <y-import :upload="upload" @submited="submited" />
  </div>
</template>

<script setup name="ProtocolField">
import {
  listProtocolField,
  getProtocolField,
  delProtocolField,
  addProtocolField,
  updateProtocolField,
} from "@/api/rms/protocol/field";
import AuField from "./components/AuField";

const route = useRoute();
const { proxy } = getCurrentInstance();
const { sys_yes_no, sys_enable_disable } = proxy.useDict(
  "sys_yes_no",
  "sys_enable_disable"
);

const id = ref(null);
const ids = ref([]);
const idsn = ref([]);
const open = ref(false);
const title = ref("");
const loading = ref(true);
const operate = ref("add");
const showSearch = ref(false);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const fieldList = ref([]);
const dateRange = ref([]);

/*** 导入参数 */
const upload = reactive({
  // 是否显示弹出层
  open: false,
  // 弹出层标题
  title: "",
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/rms/protocol/field/import/",
});

// 列显隐信息
const columns = ref([
  { key: 0, label: `协议名称`, visible: true },
  { key: 1, label: `字段名称`, visible: true },
  { key: 2, label: `字段描述`, visible: true },
  { key: 3, label: `字段别名`, visible: true },
  { key: 4, label: `字段类型`, visible: false },
  { key: 5, label: `字段长度`, visible: false },
  { key: 6, label: `过滤条件`, visible: false },
  { key: 7, label: `是否解析`, visible: true },
  { key: 8, label: `是否通联`, visible: true },
  { key: 9, label: `是否筛选`, visible: true },
  { key: 10, label: `状态`, visible: true },
  { key: 11, label: `创建时间`, visible: true },
]);

const data = reactive({
  queryParams: {
    product: route.query.product,
    protocol: route.query.protocol,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

/** 查询协议字段列表 */
function getList() {
  loading.value = true;
  listProtocolField(
    proxy.addDateRange(queryParams.value, dateRange.value)
  ).then((res) => {
    fieldList.value = res.data;
    total.value = res.total;
    loading.value = false;
  });
}

/** 多选框选中字段 */
function handleSelectionChange(selection) {
  ids.value = selection.map((item) => item.id);
  idsn.value = selection.map((item) => item.name);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.page = 1;
  getList();
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef");
  handleQuery();
}

/** 新增按钮操作 */
function handleAdd() {
  operate.value = "add";
  open.value = true;
  title.value = "添加字段";
}

/** 修改按钮操作 */
function handleEdit(row) {
  id.value = row.id || ids.value;
  operate.value = "update";
  open.value = true;
  title.value = "修改字段";
}

/** 导入按钮操作 */
function handleImport() {
  upload.title = "协议导入";
  upload.open = true;
}

/** 删除按钮操作 */
function handleDelete(row) {
  ids.value = row.id || ids.value;
  idsn.value = row.name || idsn.value;
  proxy.$modal
    .confirm('是否确认删除字段名称为"' + idsn.value + '"的字段项？')
    .then(function () {
      return delProtocolField(ids.value);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => {});
}

/** 返回按钮操作 */
function handleBack() {
  proxy.$router.back();
}

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
}

getList();
</script>
