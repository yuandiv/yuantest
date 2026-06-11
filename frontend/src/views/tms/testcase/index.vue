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
      <el-form-item label="产品名称" prop="product">
        <y-select
          v-model="queryParams.product"
          placeholder="请选择产品名称"
          :optionsFunc="listProduct"
        />
      </el-form-item>
      <el-form-item label="用例名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入用例名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="用例编号" prop="number">
        <el-input
          v-model="queryParams.number"
          placeholder="请输入用例编号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="用例类型" prop="type">
        <y-select
          v-model="queryParams.type"
          placeholder="请选择用例类型"
          :options="tms_tc_type"
        />
      </el-form-item>
      <el-form-item label="适用阶段" prop="stage">
        <y-select
          v-model="queryParams.stage"
          placeholder="请选择适用阶段"
          :options="tms_tc_stage"
        />
      </el-form-item>
      <el-form-item label="用例状态" prop="status">
        <y-select
          v-model="queryParams.status"
          placeholder="请选择用例状态"
          :options="sys_enable_disable"
        />
      </el-form-item>
      <el-form-item label="用例级别" prop="level">
        <y-select
          v-model="queryParams.level"
          placeholder="请选择用例级别"
          :options="tms_tc_level"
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
          v-hasPermi="['tms:testcase:add']"
          >新增
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="DocumentCopy"
          :disabled="single"
          @click="handleCopy"
          v-hasPermi="['tms:testcase:copy']"
          >复制</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleEdit"
          v-hasPermi="['tms:testcase:edit']"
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
          v-hasPermi="['tms:testcase:delete']"
          >删除</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Upload"
          @click="handleImport"
          v-hasPermi="['tms:testcase:import']"
          >导入
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <y-export
          :url="'tms/testcase/export/'"
          :ids="ids"
          :filename="'testcase_data'"
          v-hasPermi="['tms:testcase:export']"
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
      :data="testcaseList"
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
        label="用例级别"
        width="100"
        align="center"
        prop="level"
        v-if="columns[0].visible"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <y-dict-tag :options="tms_tc_level" :value="scope.row.level" />
        </template>
      </el-table-column>
      <el-table-column
        label="用例编号"
        min-width="300"
        align="center"
        prop="number"
        v-if="columns[1].visible"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <router-link
            :to="'/tms/testcase-info/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.number }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="用例名称"
        min-width="300"
        align="center"
        prop="name"
        v-if="columns[2].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="所属产品"
        min-width="200"
        align="center"
        prop="product.label"
        v-if="columns[3].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="所属模块"
        width="120"
        align="center"
        prop="module.label"
        v-if="columns[4].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="用例类型"
        width="120"
        align="center"
        prop="type"
        v-if="columns[5].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="tms_tc_type" :value="scope.row.type" />
        </template>
      </el-table-column>
      <el-table-column
        label="适用阶段"
        width="120"
        align="center"
        prop="stage"
        v-if="columns[6].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="tms_tc_stage" :value="scope.row.stage" />
        </template>
      </el-table-column>
      <el-table-column
        label="状态"
        width="120"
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
        label="创建人"
        width="120"
        align="center"
        prop="creator_name"
        v-if="columns[8].visible"
        sortable
        :show-overflow-tooltip="true"
      />
      <el-table-column
        label="创建时间"
        width="160"
        align="center"
        prop="create_time"
        v-if="columns[9].visible"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column
        label="修改人"
        width="120"
        align="center"
        prop="modifier_name"
        v-if="columns[10].visible"
        sortable
        :show-overflow-tooltip="true"
      />
      <el-table-column
        label="修改时间"
        width="160"
        align="center"
        prop="update_time"
        v-if="columns[11].visible"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.update_time) }}</span>
        </template>
      </el-table-column>

      <el-table-column label="操作" fixed="right" align="center" width="120">
        <template #default="scope">
          <el-tooltip content="复制" placement="top">
            <el-button
              link
              type="primary"
              icon="DocumentCopy"
              @click="handleCopy(scope.row)"
              v-hasPermi="['tms:testcase:copy']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="修改" placement="top">
            <el-button
              link
              type="primary"
              icon="Edit"
              @click="handleEdit(scope.row)"
              v-hasPermi="['tms:testcase:edit']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              link
              type="primary"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['tms:testcase:delete']"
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
    <au-case
      :id="id"
      v-model="open"
      :title="title"
      :operate="operate"
      :getMethod="getTestCase"
      :addMethod="addTestCase"
      :updateMethod="updateTestCase"
      @submited="submited"
      @close="open = false"
    >
    </au-case>

    <!-- 导入对话框-->
    <y-import :upload="upload" @submited="submited" />
  </div>
</template>

<script setup name="CaseList">
import { listProduct } from "@/api/pms/product";
import useProductStore from "@/store/modules/product";
import {
  listTestCase,
  getTestCase,
  addTestCase,
  updateTestCase,
  delTestCase,
} from "@/api/tms/testcase";
import AuCase from "./components/AuCase";

const { proxy } = getCurrentInstance();
const { sys_enable_disable, tms_tc_level, tms_tc_stage, tms_tc_type } =
  proxy.useDict(
    "sys_enable_disable",
    "tms_tc_level",
    "tms_tc_stage",
    "tms_tc_type"
  );

const route = useRoute();
const productStore = useProductStore();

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
const testcaseList = ref([]);

/*** 导入参数 */
const upload = reactive({
  // 是否显示弹出层
  open: false,
  // 弹出层标题
  title: "",
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/tms/testcase/import/",
});

const columns = ref([
  { key: 0, label: `用例级别`, visible: true },
  { key: 1, label: `用例编号`, visible: true },
  { key: 2, label: `用例名称`, visible: true },
  { key: 3, label: `所属产品`, visible: true },
  { key: 4, label: `所属模块`, visible: true },
  { key: 5, label: `用例类型`, visible: true },
  { key: 6, label: `适用阶段`, visible: true },
  { key: 7, label: `状态`, visible: true },
  { key: 8, label: `创建人`, visible: false },
  { key: 9, label: `创建时间`, visible: true },
  { key: 10, label: `修改人`, visible: false },
  { key: 11, label: `修改时间`, visible: true },
]);

const data = reactive({
  queryParams: {
    product: productStore.currentProduct?.id || route.query.product,
    module: route.query.module,
    reqs: route.query.reqs,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

watch(
  () => productStore.currentProduct,
  (newVal) => {
    if (newVal) {
      queryParams.value.product = newVal.id;
      handleQuery();
    }
  }
);

/** 查询列表 */
function getList() {
  loading.value = true;
  listTestCase(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (res) => {
      testcaseList.value = res.data;
      total.value = res.total;
      loading.value = false;
    }
  );
}

/** 搜索按钮操作 */
function handleQuery(params = {}) {
  if (params.value) {
    queryParams.value = params.value;
  }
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
  title.value = "添加用例";
}

/** 修改按钮操作 */
function handleEdit(row) {
  id.value = row.id || ids.value;
  operate.value = "update";
  open.value = true;
  title.value = "修改用例";
}

/** 修改按钮操作 */
function handleCopy(row) {
  id.value = row.id || ids.value;
  operate.value = "copy";
  open.value = true;
  title.value = "复制用例";
}

/** 导入按钮操作 */
function handleImport() {
  upload.title = "用例导入";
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
    await delTestCase(ids.value);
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

/** Expose方法 */
defineExpose({
  handleQuery,
});

onMounted(() => {
  getList();
});
</script>
