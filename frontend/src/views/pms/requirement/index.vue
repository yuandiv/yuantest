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
      <el-form-item label="模块名称" prop="product">
        <y-select
          v-model="queryParams.module"
          placeholder="请选择模块名称"
          :optionsFunc="listModule"
        />
      </el-form-item>
      <el-form-item label="需求名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入需求名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="需求分类" prop="classify">
        <y-select
          v-model="queryParams.classify"
          placeholder="请选择需求分类"
          :options="pms_req_classify"
        />
      </el-form-item>
      <el-form-item label="需求状态" prop="status">
        <y-select
          v-model="queryParams.status"
          placeholder="请选择需求状态"
          :options="pms_req_status"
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
          v-hasPermi="['pms:requirement:add']"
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
          v-hasPermi="['pms:requirement:edit']"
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
          v-hasPermi="['pms:requirement:delete']"
          >删除</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Upload"
          @click="handleImport"
          v-hasPermi="['pms:requirement:import']"
          >导入
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <y-export
          :url="'pms/requirement/export/'"
          :ids="ids"
          :filename="'requirement_data'"
          v-hasPermi="['pms:requirement:export']"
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
      :data="requirementList"
      @selection-change="handleSelectionChange"
      :tree-props="{ children: 'children', hasChildren: 'hasChildren' }"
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
        label="需求编号"
        width="300"
        align="center"
        prop="id"
        v-if="columns[0].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="需求名称"
        width="300"
        align="center"
        prop="name"
        v-if="columns[1].visible"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <router-link
            :to="'/pms/requirement-info/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.name }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="所属产品"
        width="120"
        align="center"
        prop="product_name"
        v-if="columns[2].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="所属模块"
        width="120"
        align="center"
        prop="module_name"
        v-if="columns[3].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="需求来源"
        width="120"
        align="center"
        prop="origin"
        v-if="columns[4].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="pms_req_origin" :value="scope.row.origin" />
        </template>
      </el-table-column>
      <el-table-column
        label="需求分类"
        width="120"
        align="center"
        prop="classify"
        v-if="columns[5].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="pms_req_classify" :value="scope.row.classify" />
        </template>
      </el-table-column>
      <el-table-column
        label="优先级"
        width="100"
        align="center"
        prop="priority"
        v-if="columns[6].visible"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <y-dict-tag
            :options="sys_priority_level"
            :value="scope.row.priority"
          />
        </template>
      </el-table-column>
      <el-table-column
        label="状态"
        align="center"
        prop="status"
        v-if="columns[7].visible"
        sortable
      >
        <template #default="scope">
          <y-dict-tag :options="pms_req_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column
        label="负责人"
        width="100"
        align="center"
        prop="owner_name"
        v-if="columns[8].visible"
        sortable
        :show-overflow-tooltip="true"
      />

      <el-table-column
        label="创建人"
        width="100"
        align="center"
        prop="creator_name"
        v-if="columns[9].visible"
        sortable
        :show-overflow-tooltip="true"
      />
      <el-table-column
        label="创建时间"
        align="center"
        prop="create_time"
        v-if="columns[10].visible"
        width="160"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column
        label="缺陷数"
        width="100"
        align="center"
        prop="bugs_count"
        v-if="columns[11].visible"
        sortable
        :show-overflow-tooltip="true"
      />
      <el-table-column
        label="用例数"
        width="100"
        align="center"
        prop="testcases_count"
        v-if="columns[12].visible"
        sortable
        :show-overflow-tooltip="true"
      />

      <el-table-column label="操作" fixed="right" align="center" width="250">
        <template #default="scope">
          <el-tooltip content="修改" placement="top">
            <el-button
              :disabled="scope.row.status == '4'"
              link
              type="primary"
              icon="Edit"
              @click="handleEdit(scope.row)"
              v-hasPermi="['pms:requirement:edit']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="评审" placement="top">
            <el-button
              :disabled="
                scope.row.status != ('0' && '1') ||
                !scope.row.reviewers.includes(user)
              "
              link
              type="primary"
              icon="Select"
              @click="handleReview(scope.row)"
              v-hasPermi="['pms:requirement:review']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="变更" placement="top">
            <el-button
              :disabled="scope.row.status != '2'"
              link
              type="primary"
              icon="Switch"
              @click="handleChange(scope.row)"
              v-hasPermi="['pms:requirement:change']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="关联用例" placement="top">
            <el-button
              link
              type="primary"
              icon="Connection"
              @click="handleBindingCase(scope.row)"
              v-hasPermi="['pms:requirement:edit']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="关闭" placement="top">
            <el-button
              :disabled="scope.row.status == '4'"
              link
              type="primary"
              icon="SwitchButton"
              @click="handleClose(scope.row)"
              v-hasPermi="['pms:requirement:close']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              link
              type="primary"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['pms:requirement:delete']"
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
    <au-req
      :id="id"
      v-model="openAuReq"
      :title="title"
      :operate="operate"
      :getMethod="getRequirement"
      :addMethod="addRequirement"
      :updateMethod="updateRequirement"
      @submited="submited"
      @close="openAuReq = false"
    >
    </au-req>

    <!-- 选择评审人对话框 -->
    <reviewer-select
      :id="id"
      v-model="openRsReq"
      :title="title"
      :getMethod="getRequirement"
      :updateMethod="updateRequirement"
      @submited="submited"
      @close="openRsReq = false"
    >
    </reviewer-select>

    <!-- 开始评审对话框 -->
    <req-review
      :id="id"
      v-model="openReReq"
      :title="title"
      :getMethod="getRequirement"
      :updateMethod="updateRequirement"
      @submited="submited"
      @close="openReReq = false"
    >
    </req-review>

    <!-- 关闭需求对话框 -->
    <req-close
      :id="id"
      v-model="openClReq"
      :title="title"
      :getMethod="getRequirement"
      :updateMethod="updateRequirement"
      @submited="submited"
      @close="openClReq = false"
    >
    </req-close>

    <!-- 添加用例对话框 -->
    <ad-case
      :id="id"
      v-model="openAdCase"
      :title="title"
      :getMethod="getRequirement"
      :updateMethod="updateRequirement"
      @submited="submited"
      @close="openAdCase = false"
    >
    </ad-case>

    <!-- 导入对话框-->
    <y-import :upload="upload" @submited="submited" />
  </div>
</template>

<script setup name="ReqList">
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";
import {
  listRequirement,
  getRequirement,
  addRequirement,
  updateRequirement,
  delRequirement,
} from "@/api/pms/requirement";
import AuReq from "./components/AuReq";
import AdCase from "./components/AdCase";
import ReqClose from "./components/ReqClose";
import ReqReview from "./components/ReqReview";
import ReviewerSelect from "./components/ReviewerSelect";
import useUserStore from "@/store/modules/user";

const { proxy } = getCurrentInstance();
const { pms_req_status, sys_priority_level, pms_req_origin, pms_req_classify } =
  proxy.useDict(
    "pms_req_status",
    "sys_priority_level",
    "pms_req_origin",
    "pms_req_classify"
  );

const id = ref(null);
const ids = ref([]);
const title = ref("");
const total = ref(0);
const single = ref(true);
const loading = ref(false);
const multiple = ref(true);
const operate = ref("add");
const dateRange = ref([]);
const openAuReq = ref(false);
const openReReq = ref(false);
const openRsReq = ref(false);
const openClReq = ref(false);
const openAdCase = ref(false);
const showSearch = ref(false);
const requirementList = ref([]);

/*** 导入参数 */
const upload = reactive({
  // 是否显示弹出层
  open: false,
  // 弹出层标题
  title: "",
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/pms/requirement/import/",
});

const columns = ref([
  { key: 0, label: `需求编号`, visible: false },
  { key: 1, label: `需求名称`, visible: true },
  { key: 2, label: `所属产品`, visible: true },
  { key: 3, label: `所属产品`, visible: true },
  { key: 4, label: `需求来源`, visible: true },
  { key: 5, label: `需求分类`, visible: true },
  { key: 6, label: `优先级`, visible: true },
  { key: 7, label: `状态`, visible: true },
  { key: 8, label: `负责人`, visible: true },
  { key: 9, label: `创建人`, visible: true },
  { key: 10, label: `创建时间`, visible: true },
  { key: 11, label: `缺陷数`, visible: true },
  { key: 12, label: `用例数`, visible: true },
]);

const data = reactive({
  queryParams: {
    product: undefined,
    module: undefined,
    name: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

const user = computed(() => {
  useUserStore()
    .getInfo()
    .then((res) => {
      return res.data.user.id;
    });
});

/** 查询列表 */
function getList() {
  loading.value = true;
  listRequirement(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (response) => {
      loading.value = false;
      requirementList.value = proxy.handleTree(response.data, "id");
      total.value = requirementList.value.length;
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
  openAuReq.value = true;
  title.value = "添加需求";
}

/** 修改按钮操作 */
function handleEdit(row) {
  id.value = row.id || ids.value;
  operate.value = "update";
  openAuReq.value = true;
  title.value = "修改需求";
}

/** 导入按钮操作 */
function handleImport() {
  upload.title = "需求导入";
  upload.open = true;
}

/** 评审按钮操作 */
function handleReview(row) {
  id.value = row.id || ids.value;
  title.value = "需求评审";
  if (row.status == "1") {
    openReReq.value = true;
  } else {
    openRsReq.value = true;
  }
}

/** 变更操作 */
function handleChange(row) {
  id.value = row.id || ids.value;
  openAuReq.value = true;
  title.value = "变更需求";
  operate.value = "change";
}

/** 关联用例操作 */
function handleBindingCase(row) {
  id.value = row.id || ids.value;
  openAdCase.value = true;
  title.value = "关联用例";
}

/** 关闭操作 */
function handleClose(row) {
  id.value = row.id || ids.value;
  openClReq.value = true;
  title.value = "关闭需求";
}

/** 删除按钮操作 */
async function handleDelete(row) {
  ids.value = [row.id] || ids.value;
  try {
    await proxy.$modal.confirm("是否确认删除选中的需求信息？");
    await delRequirement(ids.value);
    proxy.$modal.msgSuccess("删除成功");
    proxy.$refs.tableRef.clearSelection();
    getList();
  } catch (error) {
    console.error(error);
  }
}

onMounted(() => {
  getList();
});

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
}

/** Expose方法 */
defineExpose({
  handleQuery,
});
</script>
