<template>
  <div class="app-container">
    <!--对象搜索-->
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="接口名称" prop="name">
        <el-input v-model="queryParams.name" placeholder="请输入接口名称" clearable style="width: 240px"
          @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="接口描述" prop="desc">
        <el-input v-model="queryParams.desc" placeholder="请输入接口描述" clearable style="width: 240px"
          @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="接口状态" clearable style="width: 240px">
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
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['sms:protocol:add']">新增
        </el-button>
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
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns"></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table v-loading="loading" row-key="id" :data="typeList" @selection-change="handleSelectionChange" border>
      <el-table-column type="selection" width="50" align="center" reserve-selection />
      <el-table-column label="序号" width="100" align="center" type="index">
        <template #default="scope">
          {{ scope.$index + (queryParams.page - 1) * queryParams.limit + 1 }}
        </template>
      </el-table-column>
      <el-table-column label="接口名称" align="center" prop="name" v-if="columns[0].visible" :show-overflow-tooltip="true"
        sortable>
        <template #default="scope">
          <router-link :to="'/sms/protocol-field/index/' + scope.row.id" class="link-type">
            <span>{{ scope.row.name }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column label="请求类型" align="center" prop="status" v-if="columns[2].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="路径" align="center" prop="desc" v-if="columns[1].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="用例数" align="center" prop="field_count" v-if="columns[4].visible" sortable />
      <el-table-column label="状态" align="center" prop="status" v-if="columns[2].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" v-if="columns[5].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="创建时间" align="center" prop="create_time" v-if="columns[6].visible" sortable width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" fixed="right" width="150" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleEdit(scope.row)" v-hasPermi="['sms:protocol:edit']">
            修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)"
            v-hasPermi="['sms:protocol:delete']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!--列表分页-->
    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.page" v-model:limit="queryParams.limit"
      @pagination="getList" />

    <!-- 添加或修改对话框 -->
    <au-api :id="id" v-model="open" :title="title" :operType="operType" :getMethod="getType" :addMethod="addType"
      :updateMethod="updateType" @submited="submited" @close="open = false">
    </au-api>

    <!-- 测试话框 -->
    <runner v-model="openRunner" :title="title" @close="openRunner = false" />

    <!-- 导入对话框 -->
    <el-dialog :title="upload.title" v-model="upload.open" width="400px" append-to-body>
      <el-upload ref="uploadRef" :limit="1" accept=".xlsx, .xls" :headers="upload.headers"
        :action="upload.url + '?updateSupport=' + upload.updateSupport" :disabled="upload.isUploading"
        :on-progress="handleFileUploadProgress" :on-success="handleFileSuccess" :auto-upload="false" drag>
        <el-icon class="el-icon--upload">
          <upload-filled />
        </el-icon>
        <div class="el-upload__text">将文件拖到此处，或<em>点击上传</em></div>
        <template #tip>
          <div class="el-upload__tip text-center">
            <div class="el-upload__tip">
              <el-checkbox v-model="upload.updateSupport" />是否更新已经存在的数据
            </div>
            <span>仅允许导入xls、xlsx格式文件。</span>
            <el-link type="primary" :underline="false" style="font-size: 12px; vertical-align: baseline"
              @click="importTemplate">下载模板</el-link>
          </div>
        </template>
      </el-upload>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitFileForm">确 定</el-button>
          <el-button @click="upload.open = false">取 消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="ProtocolType">
import { getToken, tokenKey } from "@/utils/auth";
import {
  listType,
  getType,
  delType,
  addType,
  updateType,
} from "@/api/sms/protocol/type";
import AuApi from "./AuApi";
import Runner from "./Runner";

const { proxy } = getCurrentInstance();
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");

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
const typeList = ref([]);
const dateRange = ref([]);

/*** 接口导入参数 */
const upload = reactive({
  // 是否显示弹出层（接口导入）
  open: false,
  // 弹出层标题（接口导入）
  title: "",
  // 是否禁用上传
  isUploading: false,
  // 是否更新已经存在的接口数据
  updateSupport: 0,
  // 设置上传的请求头部
  headers: { Authorization: "Bearer " + getToken(tokenKey.access) },
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/sms/protocol/type/import",
});

// 列显隐信息
const columns = ref([
  { key: 0, label: `接口名称`, visible: true },
  { key: 1, label: `接口描述`, visible: true },
  { key: 2, label: `状态`, visible: true },
  { key: 3, label: `字段统计`, visible: true },
  { key: 4, label: `用例统计`, visible: true },
  { key: 5, label: `备注`, visible: false },
  { key: 6, label: `创建时间`, visible: true },
]);

const data = reactive({
  queryParams: {
    name: undefined,
    desc: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

/** 查询接口列表 */
function getList() {
  loading.value = true;
  listType(proxy.addDateRange(queryParams.value, dateRange.value)).then((res) => {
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
  title.value = "添加接口";
};

/** 新增按钮操作 */
function handleRunner() {
  openRunner.value = true;
  title.value = "接口测试";
};

/** 修改按钮操作 */
function handleEdit(row) {
  id.value = row.id || ids.value;
  operType.value = "update";
  open.value = true;
  title.value = "修改接口";
};

/** 删除按钮操作 */
function handleDelete(row) {
  ids.value = row.id || ids.value;
  idsn.value = row.name || idsn.value;
  proxy.$modal
    .confirm('是否确认删除接口名称为"' + idsn.value + '"的数据项？')
    .then(function () {
      return delType(ids.value);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => { });
};

/** 导入按钮操作 */
function handleImport() {
  upload.title = "接口导入";
  upload.open = true;
};

/** 下载模板操作 */
function importTemplate() {
  proxy.download(
    "sms/protocol/importTemplate",
    {},
    `protocol_template_${new Date().getTime()}.xlsx`
  );
};

/**文件上传中处理 */
const handleFileUploadProgress = (event, file, fileList) => {
  upload.isUploading = true;
};

/** 文件上传成功处理 */
const handleFileSuccess = (res, file, fileList) => {
  upload.open = false;
  upload.isUploading = false;
  proxy.$refs["uploadRef"].handleRemove(file);
  proxy.$alert(
    "<div style='overflow: auto;overflow-x: hidden;max-height: 70vh;padding: 10px 20px 0;'>" +
    res.msg +
    "</div>",
    "导入结果",
    { dangerouslyUseHTMLString: true }
  );
  getList();
};

/** 提交上传文件 */
function submitFileForm() {
  proxy.$refs["uploadRef"].submit();
};

/** 导出按钮操作 */
function handleExport() {
  proxy.download(
    "/sms/protocol/type/export",
    {
      ids,
    },
    `protocol_${new Date().getTime()}.xlsx`
  );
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
