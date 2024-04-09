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
          v-hasPermi="['rms:packet:add']"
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
          v-hasPermi="['rms:packet:edit']"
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
          v-hasPermi="['rms:packet:delete']"
          >删除</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Upload"
          @click="handleImport"
          v-hasPermi="['rms:packet:import']"
          >导入
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <y-export
          :url="'rms/packet/field/export/'"
          :ids="ids"
          :filename="'packet_field'"
          v-hasPermi="['rms:packet:export']"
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
        v-if="columns[1].visible"
        sortable
      />
      <el-table-column
        label="报文名称"
        align="center"
        prop="packet.label"
        v-if="columns[2].visible"
        sortable
      />
      <el-table-column
        label="字段名称"
        align="center"
        prop="name"
        v-if="columns[3].visible"
        sortable
      />
      <el-table-column
        label="字段描述"
        align="center"
        prop="desc"
        v-if="columns[4].visible"
        sortable
      />
      <el-table-column
        label="字段类型"
        align="center"
        prop="type"
        v-if="columns[5].visible"
        sortable
      />
      <el-table-column
        label="字段长度"
        align="center"
        prop="length"
        v-if="columns[6].visible"
        sortable
      />
      <el-table-column
        label="状态"
        align="center"
        prop="status"
        v-if="columns[7].visible"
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
        v-if="columns[8].visible"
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
            v-hasPermi="['rms:packet:edit']"
          >
            修改</el-button
          >
          <el-button
            link
            type="primary"
            icon="Delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['rms:packet:delete']"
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
      :getMethod="getPacketField"
      :addMethod="addPacketField"
      :updateMethod="updatePacketField"
      @submited="submited"
      @close="open = false"
    >
    </au-field>

    <!-- 导入对话框-->
    <y-import :upload="upload" @submited="submited" />
  </div>
</template>

<script setup name="PacketField">
import {
  listPacketField,
  getPacketField,
  delPacketField,
  addPacketField,
  updatePacketField,
} from "@/api/rms/packet/field";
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
  url: import.meta.env.VITE_APP_BASE_API + "/rms/packet/field/import/",
});

// 列显隐信息
const columns = ref([
  { key: 0, label: `产品名称`, visible: true },
  { key: 1, label: `报文名称`, visible: true },
  { key: 2, label: `字段名称`, visible: true },
  { key: 3, label: `字段描述`, visible: true },
  { key: 4, label: `字段别名`, visible: true },
  { key: 5, label: `字段类型`, visible: true },
  { key: 6, label: `字段长度`, visible: true },
  { key: 7, label: `状态`, visible: true },
  { key: 8, label: `创建时间`, visible: true },
]);

const data = reactive({
  queryParams: {
    product: route.query.product,
    packet: route.query.packet,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

/** 查询报文字段列表 */
function getList() {
  loading.value = true;
  listPacketField(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (res) => {
      fieldList.value = res.data;
      total.value = res.total;
      loading.value = false;
    }
  );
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
  upload.title = "报文导入";
  upload.open = true;
}

/** 删除按钮操作 */
function handleDelete(row) {
  ids.value = row.id || ids.value;
  idsn.value = row.name || idsn.value;
  proxy.$modal
    .confirm('是否确认删除字段名称为"' + idsn.value + '"的字段项？')
    .then(function () {
      return delPacketField(ids.value);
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
