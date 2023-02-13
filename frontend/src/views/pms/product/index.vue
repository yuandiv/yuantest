<template>
  <div class="app-container">
    <!--对象搜索树型列表-->
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="产品名称" prop="name">
        <el-input v-model="queryParams.name" placeholder="请输入产品名称" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="产品类型" prop="type">
        <el-input v-model="queryParams.type" placeholder="请输入产品类型" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="产品状态" prop="status">
        <y-select v-model="queryParams.status" placeholder="请选择产品状态" :options="sys_normal_disable" />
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
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['pms:product:add']">新增
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleEdit"
          v-hasPermi="['pms:product:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['pms:product:delete']">删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Upload" @click="handleImport" v-hasPermi="['pms:product:import']">导入
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Download" @click="handleExport" v-hasPermi="['pms:product:export']">
          导出
        </el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns" />
    </el-row>

    <!--对象列表-->
    <el-table v-loading="loading" :data="productList" @selection-change="handleSelectionChange" border>
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="序号" width="100" align="center" type="index">
        <template #default="scope">
          {{ scope.$index + (queryParams.page - 1) * queryParams.limit + 1 }}
        </template>
      </el-table-column>
      <el-table-column label="产品编号" align="center" prop="number" v-if="columns[0].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="产品名称" align="center" prop="name" v-if="columns[1].visible" :show-overflow-tooltip="true"
        sortable>
        <template #default="scope">
          <router-link :to="'/pms/product-info/index/' + scope.row.id" class="link-type">
            <span>{{ scope.row.name }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column label="产品类型" align="center" prop="type" v-if="columns[2].visible" :show-overflow-tooltip="true"
        sortable>
        <template #default="scope">
          <dict-tag :options="pms_product_type" :value="scope.row.type" />
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" v-if="columns[3].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="状态" align="center" prop="status" v-if="columns[4].visible" :show-overflow-tooltip="true"
        sortable>
        <template #default="scope">
          <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="创建时间" align="center" prop="create_time" v-if="columns[5].visible" sortable width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" fixed="right" align="center" width="200" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-tooltip content="修改" placement="top">
            <el-button link type="primary" icon="Edit" @click="handleEdit(scope.row)" v-hasPermi="['pms:product:edit']">
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)"
              v-hasPermi="['pms:product:delete']">
            </el-button>
          </el-tooltip>
        </template>
      </el-table-column>
    </el-table>

    <!--列表分页-->
    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.page" v-model:limit="queryParams.limit"
      @pagination="getList" />

    <!-- 添加或修改对话框 -->
    <au-prod :id="id" v-model="open" :title="title" :operType="operType" :getMethod="getProduct" :addMethod="addProduct"
      :updateMethod="updateProduct" @submited="submited" @close="open = false">
    </au-prod>

    <!-- 导入对话框-->
    <y-import :upload="upload" :importTemplate="importTemplate" @submited="submited" />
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

const { proxy } = getCurrentInstance();
const { pms_product_type, sys_normal_disable } = proxy.useDict("pms_product_type", "sys_normal_disable");

const id = ref(null);
const ids = ref([]);
const idsn = ref([]);
const open = ref(false);
const title = ref("");
const total = ref(0);
const single = ref(true);
const loading = ref(false);
const multiple = ref(true);
const operType = ref("add");
const dateRange = ref([]);
const showSearch = ref(false);
const productList = ref([]);

/*** 导入参数 */
const upload = reactive({
  // 是否显示弹出层
  open: false,
  // 弹出层标题
  title: "",
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/pms/product/import",
});

const columns = ref([
  { key: 0, label: `产品编号`, visible: true },
  { key: 1, label: `产品名称`, visible: true },
  { key: 2, label: `产品类型`, visible: true },
  { key: 3, label: `备注`, visible: false },
  { key: 4, label: `状态`, visible: true },
  { key: 5, label: `创建时间`, visible: true },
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
  idsn.value = selection.map((item) => item.name);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** 新增按钮操作 */
function handleAdd() {
  operType.value = "add";
  open.value = true;
  title.value = "添加产品";
}

/** 修改按钮操作 */
function handleEdit(row) {
  id.value = row.id || ids.value;
  operType.value = "update";
  open.value = true;
  title.value = "修改产品";
}

/** 导入按钮操作 */
function handleImport() {
  upload.title = "产品导入";
  upload.open = true;
};

/** 导出按钮操作 */
function handleExport() {
  proxy.download(
    "pms/product/export",
    {
      ids,
    },
    `prodcut_data_${new Date().getTime()}.xlsx`
  );
};

/** 下载模板操作 */
function importTemplate() {
  let url = 'media/files/9/b/9b6a4ee36e9ae1187d97918a10c2fa53_UVrfqD4.xlsx'
  proxy.download(
    "sys/file/download/",
    {
      url
    },
    `product_template_${new Date().getTime()}.xlsx`
  );
};

/** 删除按钮操作 */
function handleDelete(row) {
  ids.value = row.id || ids.value;
  idsn.value = row.name || idsn.value
  proxy.$modal
    .confirm(
      '是否确认删除产品名称为"' +
      idsn.value +
      '"的数据项? 若确认删除，该产品关联信息也将被删除！'
    )
    .then(() => {
      return delProduct(ids.value);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => { });
}

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
}
getList();
</script>
