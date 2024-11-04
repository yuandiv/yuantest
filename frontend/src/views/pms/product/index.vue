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
      <el-form-item label="产品名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入产品名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="产品类型" prop="type">
        <y-select
          v-model="queryParams.type"
          placeholder="请选择产品类型"
          :options="pms_product_type"
        />
      </el-form-item>
      <el-form-item label="产品状态" prop="status">
        <y-select
          v-model="queryParams.status"
          placeholder="请选择产品状态"
          :options="sys_enable_disable"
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
          v-hasPermi="['pms:product:add']"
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
          v-hasPermi="['pms:product:edit']"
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
          v-hasPermi="['pms:product:delete']"
          >删除</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Upload"
          @click="handleImport"
          v-hasPermi="['pms:product:import']"
          >导入
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <y-export
          :url="'pms/product/export/'"
          :ids="ids"
          :filename="'product_data'"
          v-hasPermi="['pms:product:export']"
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
      :data="productList"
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
        label="产品名称"
        align="center"
        min-width="300"
        prop="name"
        v-if="columns[0].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="'/pms/product-info/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.name }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="产品编号"
        align="center"
        width="120"
        prop="number"
        v-if="columns[1].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="产品类型"
        align="center"
        width="120"
        prop="type"
        v-if="columns[2].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="pms_product_type" :value="scope.row.type" />
        </template>
      </el-table-column>
      <el-table-column
        label="模块数"
        align="center"
        width="120"
        prop="mods_count"
        v-if="columns[3].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="`/pms/module/?product=${scope.row.id}`"
            class="link-type"
          >
            <span>{{ scope.row.mods_count }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="版本数"
        align="center"
        width="120"
        prop="vers_count"
        v-if="columns[4].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="`/pms/version/?product=${scope.row.id}`"
            class="link-type"
          >
            <span>{{ scope.row.vers_count }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="需求数"
        align="center"
        width="120"
        prop="reqs_count"
        v-if="columns[5].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="`/pms/requirement/?product=${scope.row.id}`"
            class="link-type"
          >
            <span>{{ scope.row.reqs_count }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="用例数"
        align="center"
        width="120"
        prop="cases_count"
        v-if="columns[6].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="`/tms/testcase/?product=${scope.row.id}`"
            class="link-type"
          >
            <span>{{ scope.row.cases_count }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="缺陷数"
        align="center"
        width="120"
        prop="bugs_count"
        v-if="columns[7].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="`/tms/bug/?product=${scope.row.id}`"
            class="link-type"
          >
            <span>{{ scope.row.bugs_count }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="负责人"
        align="center"
        width="180"
        prop="owner_name"
        v-if="columns[8].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="状态"
        align="center"
        width="120"
        prop="status"
        v-if="columns[9].visible"
        :show-overflow-tooltip="true"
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
        v-if="columns[10].visible"
        sortable
        width="160"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" fixed="right" align="center" width="120">
        <template #default="scope">
          <el-tooltip content="同步" placement="top">
            <el-button
              link
              type="primary"
              icon="RefreshLeft"
              @click="handleSync(scope.row)"
              v-hasPermi="['pms:product:sync']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="修改" placement="top">
            <el-button
              link
              type="primary"
              icon="Edit"
              @click="handleEdit(scope.row)"
              v-hasPermi="['pms:product:edit']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              link
              type="primary"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['pms:product:delete']"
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

    <!-- 添加或修改对话框 -->
    <au-prod
      :id="id"
      v-model="open"
      :title="title"
      :operate="operate"
      :getMethod="getProduct"
      :addMethod="addProduct"
      :updateMethod="updateProduct"
      @submited="submited"
      @close="open = false"
    >
    </au-prod>

    <!-- 导入对话框-->
    <y-import :upload="upload" @submited="submited" />

    <!-- 同步对话框-->
    <prod-sync
      :id="id"
      :title="title"
      v-model="openProdSync"
      @submited="submited"
      @close="openProdSync = false"
    >
    </prod-sync>
  </div>
</template>

<script setup name="ProductManager">
import {
  listProduct,
  getProduct,
  addProduct,
  updateProduct,
  delProduct,
} from "@/api/pms/product";
import AuProd from "./components/AuProd";
import ProdSync from "./components/ProdSync";

const { proxy } = getCurrentInstance();
const { pms_product_type, sys_enable_disable } = proxy.useDict(
  "pms_product_type",
  "sys_enable_disable"
);

const id = ref(null);
const ids = ref([]);
const open = ref(false);
const title = ref("");
const total = ref(0);
const single = ref(true);
const loading = ref(false);
const multiple = ref(true);
const operate = ref("add");
const dateRange = ref([]);
const showSearch = ref(false);
const productList = ref([]);
const openProdSync = ref(false);

/*** 导入参数 */
const upload = reactive({
  open: false,
  title: "",
  url: import.meta.env.VITE_APP_BASE_API + "/pms/product/import/",
  temp_url: "media/files/5/8/581b061048df5921bc0ac935a3d1dcf1.xlsx",
  temp_name: "产品导入模板",
});

const columns = ref([
  { key: 0, label: `产品名称`, visible: true },
  { key: 1, label: `产品编号`, visible: true },
  { key: 2, label: `产品类型`, visible: true },
  { key: 3, label: `模块数`, visible: true },
  { key: 4, label: `版本数`, visible: true },
  { key: 5, label: `需求数`, visible: true },
  { key: 6, label: `用例数`, visible: true },
  { key: 7, label: `缺陷数`, visible: true },
  { key: 8, label: `负责人`, visible: true },
  { key: 9, label: `状态`, visible: true },
  { key: 10, label: `创建时间`, visible: true },
]);

const data = reactive({
  queryParams: {
    name: undefined,
    number: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

/** 查询列表 */
function getList() {
  loading.value = true;
  listProduct(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (response) => {
      loading.value = false;
      productList.value = response.data;
      total.value = response.total;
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
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** 新增按钮操作 */
function handleAdd() {
  operate.value = "add";
  open.value = true;
  title.value = "添加产品";
}

/** 同步按钮操作 */
function handleSync(row) {
  id.value = row.id || ids.value;
  openProdSync.value = true;
  title.value = "产品同步";
}

/** 修改按钮操作 */
function handleEdit(row) {
  id.value = row.id || ids.value;
  operate.value = "update";
  open.value = true;
  title.value = "修改产品";
}

/** 导入按钮操作 */
function handleImport() {
  upload.title = "产品导入";
  upload.open = true;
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
    await delProduct(ids.value);
    proxy.$modal.msgSuccess("删除成功");
    proxy.$refs.tableRef.clearSelection();
    getList();
  } catch (error) {
    console.error(error);
  }
}

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
}

onMounted(() => {
  getList();
});
</script>
