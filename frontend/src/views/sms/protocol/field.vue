<template>
  <div class="app-container">
    <!--对象搜索-->
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="80px">
      <el-form-item label="协议名称" prop="protocol">
        <y-select v-model="queryParams.protocol" placeholder="请选择协议名称" :getOptions="listType" :options="
          queryParams.protocol ? proxy.initOptions(
            queryParams.protocol,
            queryParams.protoName
          ) : []
        " />
      </el-form-item>
      <el-form-item label="字段名称" prop="name">
        <el-input v-model="queryParams.name" placeholder="请输入字段名称" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="字段描述" prop="desc">
        <el-input v-model="queryParams.desc" placeholder="请输入字段描述" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="SDX别名" prop="sdx">
        <el-input v-model="queryParams.sdx" placeholder="请输入SDX别名" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="是否解析" prop="isjx">
        <y-select v-model="queryParams.isjx" placeholder="是否解析" :options="sys_yes_no" />
      </el-form-item>
      <el-form-item label="是否通联" prop="istl">
        <y-select v-model="queryParams.istl" placeholder="是否通联" :options="sys_yes_no" />
      </el-form-item>
      <el-form-item label="是否筛选" prop="issx">
        <y-select v-model="queryParams.issx" placeholder="是否筛选" :options="sys_yes_no" />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <y-select v-model="queryParams.status" placeholder="字段状态" :options="sys_normal_disable" />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!--对象操作-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Back" @click="handleBack">返回</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['sms:protocol:add']">新增</el-button>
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
        <el-button type="warning" plain icon="Download" @click="handleExport" v-hasPermi="['sms:protocol:export']">导出
        </el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns"></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table v-loading="loading" row-key="id" :data="fieldList" @selection-change="handleSelectionChange" border>
      <el-table-column type="selection" width="50" align="center" reserve-selection />
      <el-table-column label="序号" width="100" align="center" type="index">
        <template #default="scope">
          {{ scope.$index + (queryParams.page - 1) * queryParams.limit + 1 }}
        </template>
      </el-table-column>
      <el-table-column label="协议名称" align="center" prop="proto_name" v-if="columns[0].visible" sortable />
      <el-table-column label="字段名称" align="center" prop="name" v-if="columns[1].visible" sortable />
      <el-table-column label="字段描述" align="center" prop="desc" v-if="columns[2].visible" sortable />
      <el-table-column label="SDX别名" align="center" prop="sdx" v-if="columns[3].visible" sortable />
      <el-table-column label="字段类型" align="center" prop="type" v-if="columns[4].visible" sortable />
      <el-table-column label="字段长度" align="center" prop="length" v-if="columns[5].visible" sortable />
      <el-table-column label="过滤条件" align="center" prop="tshark" v-if="columns[6].visible" sortable />
      <el-table-column label="是否解析" align="center" prop="isjx" v-if="columns[7].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_yes_no" :value="scope.row.isjx" />
        </template>
      </el-table-column>
      <el-table-column label="是否通联" align="center" prop="istl" v-if="columns[8].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_yes_no" :value="scope.row.istl" />
        </template>
      </el-table-column>
      <el-table-column label="是否筛选" align="center" prop="issx" v-if="columns[9].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_yes_no" :value="scope.row.issx" />
        </template>
      </el-table-column>
      <el-table-column label="用例统计" align="center" prop="case_count" v-if="columns[10].visible" sortable />
      <el-table-column label="状态" align="center" prop="status" v-if="columns[11].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="创建时间" align="center" prop="create_time" v-if="columns[12].visible" sortable width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" fixed="right" align="center" width="150" class-name="small-padding fixed-width">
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
    <au-field :id="id" v-model="open" :title="title" :operType="operType" :getMethod="getField" :addMethod="addField"
      :updateMethod="updateField" @submited="submited" @close="open = false">
    </au-field>

    <!--导入对话框 -->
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
              <el-checkbox v-model="upload.updateSupport" />是否更新已经存在的字段数据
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

<script setup name="ProtocolField">
import { getToken, tokenKey } from "@/utils/auth";
import { getType, listType } from "@/api/sms/protocol/type";
import {
  listField,
  getField,
  delField,
  addField,
  updateField,
} from "@/api/sms/protocol/field";
import AuField from "./components/AuField"

const route = useRoute();
const { proxy } = getCurrentInstance();
const { sys_yes_no, sys_normal_disable } = proxy.useDict(
  "sys_yes_no",
  "sys_normal_disable"
);

const id = ref(null);
const ids = ref([]);
const idsn = ref([]);
const open = ref(false);
const title = ref("");
const loading = ref(true);
const operType = ref("add");
const showSearch = ref(false);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const fieldList = ref([]);
const dateRange = ref([]);

/*** 字段导入参数 */
const upload = reactive({
  // 是否显示弹出层（字段导入）
  open: false,
  // 弹出层标题（字段导入）
  title: "",
  // 是否禁用上传
  isUploading: false,
  // 是否更新已经存在的字段数据
  updateSupport: 0,
  // 设置上传的请求头部
  headers: { Authorization: "Bearer " + getToken(tokenKey.access) },
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/sms/protocol/field/import",
});

// 列显隐信息
const columns = ref([
  { key: 0, label: `协议名称`, visible: true },
  { key: 1, label: `字段名称`, visible: true },
  { key: 2, label: `字段描述`, visible: true },
  { key: 3, label: `SDX别名`, visible: true },
  { key: 4, label: `字段类型`, visible: false },
  { key: 5, label: `字段长度`, visible: false },
  { key: 6, label: `过滤条件`, visible: false },
  { key: 7, label: `是否解析`, visible: true },
  { key: 8, label: `是否通联`, visible: true },
  { key: 9, label: `是否筛选`, visible: true },
  { key: 10, label: `用例统计`, visible: true },
  { key: 11, label: `状态`, visible: true },
  { key: 12, label: `创建时间`, visible: true },
]);

const data = reactive({
  queryParams: {
    protocol: route.params.id,
    protoName: undefined,
    name: undefined,
    sdx: undefined,
    desc: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

function getTypeInfo() {
  getType(queryParams.value.protocol).then((res) => {
    queryParams.value.protoName = res.data.name
  })
}

/** 查询协议字段列表 */
function getList() {
  loading.value = true;
  listField(proxy.addDateRange(queryParams.value, dateRange.value)).then((res) => {
    fieldList.value = res.data;
    total.value = res.total;
    loading.value = false;
    getTypeInfo()
  });
};

/** 多选框选中字段 */
function handleSelectionChange(selection) {
  ids.value = selection.map((item) => item.id);
  idsn.value = selection.map((item) => item.name);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
};

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.page = 1;
  getList();
};

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef");
  handleQuery();
};

/** 新增按钮操作 */
function handleAdd() {
  operType.value = "add";
  open.value = true;
  title.value = "添加协议字段";
};

/** 修改按钮操作 */
function handleEdit(row) {
  id.value = row.id || ids.value;
  operType.value = "update";
  open.value = true;
  title.value = "修改协议字段";
};

/** 删除按钮操作 */
function handleDelete(row) {
  ids.value = row.id || ids.value;
  idsn.value = row.name || idsn.value;
  proxy.$modal
    .confirm('是否确认删除字段名称为"' + idsn.value + '"的字段项？')
    .then(function () {
      return delField(ids.value);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => {

    });
};

/** 返回按钮操作 */
function handleBack() {
  proxy.$router.back();
};

/** 导入按钮操作 */
function handleImport() {
  upload.title = "字段导入";
  upload.open = true;
};

/** 下载模板操作 */
function importTemplate() {
  proxy.download(
    "system/user/importTemplate",
    {},
    `user_template_${new Date().getTime()}.xlsx`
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
    "sms/protocol/field/export",
    {
      ids,
    },
    `field_data_${new Date().getTime()}.xlsx`
  );
};

/** 添加/修改对象后触发事件 */
function submited() {
  getList();
}

getList();
</script>
