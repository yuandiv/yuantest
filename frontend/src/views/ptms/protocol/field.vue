<template>
  <div class="app-container">
    <!--对象搜索-->
    <el-form
      :model="queryParams"
      ref="queryRef"
      :inline="true"
      v-show="showSearch"
      label-width="68px"
    >
      <el-form-item label="协议名称" prop="protocol">
        <el-select v-model="queryParams.protocol">
          <el-option
            v-for="item in typeOptions"
            :key="item.id"
            :label="item.name"
            :value="item.id"
          />
        </el-select>
      </el-form-item>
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
      <el-form-item label="SDX别名" prop="sdx">
        <el-input
          v-model="queryParams.sdx"
          placeholder="请输入字段名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="是否解析" prop="isjx">
        <el-select
          v-model="queryParams.isjx"
          placeholder="是否解析"
          clearable
        >
          <el-option
            v-for="dict in sys_yes_no"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="是否通联" prop="istl">
        <el-select
          v-model="queryParams.istl"
          placeholder="是否通联"
          clearable
        >
          <el-option
            v-for="dict in sys_yes_no"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="是否筛选" prop="issx">
        <el-select
          v-model="queryParams.issx"
          placeholder="字段状态"
          clearable
        >
          <el-option
            v-for="dict in sys_yes_no"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="字段状态"
          clearable
        >
          <el-option
            v-for="dict in sys_normal_disable"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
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
          v-hasPermi="['ptms:protocol:add']"
          >新增</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['ptms:protocol:edit']"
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
          v-hasPermi="['ptms:protocol:remove']"
          >删除</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="info"
          plain
          icon="Upload"
          @click="handleImport"
          v-hasPermi="['ptms:protocol:import']"
          >导入</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['ptms:protocol:export']"
          >导出</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Close" @click="handleClose"
          >关闭</el-button
        >
      </el-col>
      <right-toolbar
        v-model:showSearch="showSearch"
        @queryTable="getList"
        :columns="columns"
      ></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table
      v-loading="loading"
      :data="dataList"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column
        label="字段名称"
        align="center"
        prop="name"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="字段描述"
        align="center"
        prop="desc"
        v-if="columns[1].visible"
        sortable
      />
      <el-table-column
        label="SDX别名"
        align="center"
        prop="sdx"
        v-if="columns[2].visible"
        sortable
      />
      <el-table-column
        label="字段类型"
        align="center"
        prop="type"
        v-if="columns[3].visible"
        sortable
      />
      <el-table-column
        label="字段长度"
        align="center"
        prop="length"
        v-if="columns[4].visible"
        sortable
      />
      <el-table-column
        label="过滤条件"
        align="center"
        prop="tshark"
        v-if="columns[5].visible"
        sortable
      />
      <el-table-column
        label="是否解析"
        align="center"
        prop="isjx"
        v-if="columns[6].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="sys_yes_no" :value="scope.row.isjx" />
        </template>
      </el-table-column>
      <el-table-column
        label="是否通联"
        align="center"
        prop="istl"
        v-if="columns[7].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="sys_yes_no" :value="scope.row.istl" />
        </template>
      </el-table-column>
      <el-table-column
        label="是否筛选"
        align="center"
        prop="issx"
        v-if="columns[8].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="sys_yes_no" :value="scope.row.issx" />
        </template>
      </el-table-column>
      <el-table-column
        label="用例统计"
        align="center"
        prop="caseCount"
        v-if="columns[9].visible"
        sortable
      />
      <el-table-column
        label="状态"
        align="center"
        prop="status"
        v-if="columns[10].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column
        label="创建时间"
        align="center"
        prop="createTime"
        v-if="columns[11].visible"
        sortable
        width="160"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column
        label="操作"
        align="center"
        width="150"
        class-name="small-padding fixed-width"
      >
        <template #default="scope">
          <el-button
            type="text"
            icon="Edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['ptms:protocol:edit']"
            >修改</el-button
          >
          <el-button
            type="text"
            icon="Delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['ptms:protocol:remove']"
            >删除</el-button
          >
        </template>
      </el-table-column>
    </el-table>

    <!--列表分页-->
    <pagination
      v-show="total > 0"
      :total="total"
      v-model:page="queryParams.page"
      v-model:limit="queryParams.limit"
      @pagination="getList"
    />

    <!-- 添加或修改参数配置对话框 -->
    <el-dialog :title="title" v-model="open" width="680px" append-to-body>
      <el-form ref="dataRef" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="协议名称">
              <el-input v-model="defaultProtocolName" :disabled="true" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="字段名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入字段名称" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="SDX别名" prop="sdx">
              <el-input v-model="form.sdx" placeholder="请输入sdx别名" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="字段类型" prop="type">
              <el-input v-model="form.type" placeholder="请输入字段类型" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="字段长度" prop="length">
              <el-input v-model="form.length" placeholder="请输入字段长度" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="过滤条件" prop="tshark">
              <el-input v-model="form.tshark" placeholder="请输入过滤条件" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="字段描述" prop="desc">
              <el-input v-model="form.desc" placeholder="请输入字段描述" />
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="12">
            <el-form-item label="是否解析" prop="isjx">
              <el-radio-group v-model="form.isjx">
                <el-radio
                  v-for="dict in sys_yes_no"
                  :key="dict.value"
                  :label="dict.value"
                  >{{ dict.label }}</el-radio
                >
              </el-radio-group>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="是否通联" prop="istl">
              <el-radio-group v-model="form.istl">
                <el-radio
                  v-for="dict in sys_yes_no"
                  :key="dict.value"
                  :label="dict.value"
                  >{{ dict.label }}</el-radio
                >
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="12">
            <el-form-item label="是否筛选" prop="issx">
              <el-radio-group v-model="form.issx">
                <el-radio
                  v-for="dict in sys_yes_no"
                  :key="dict.value"
                  :label="dict.value"
                  >{{ dict.label }}</el-radio
                >
              </el-radio-group>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="字段状态" prop="status">
              <el-radio-group v-model="form.status">
                <el-radio
                  v-for="dict in sys_normal_disable"
                  :key="dict.value"
                  :label="dict.value"
                  >{{ dict.label }}</el-radio
                >
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="24">
            <el-form-item label="字段示例" prop="demo">
              <el-input
                v-model="form.demo"
                type="textarea"
                placeholder="请输入字段示例"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="备注" prop="remark">
              <el-input
                v-model="form.remark"
                type="textarea"
                placeholder="请输入内容"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>

    <!--导入对话框 -->
    <el-dialog
      :title="upload.title"
      v-model="upload.open"
      width="400px"
      append-to-body
    >
      <el-upload
        ref="uploadRef"
        :limit="1"
        accept=".xlsx, .xls"
        :headers="upload.headers"
        :action="upload.url + '?updateSupport=' + upload.updateSupport"
        :disabled="upload.isUploading"
        :on-progress="handleFileUploadProgress"
        :on-success="handleFileSuccess"
        :auto-upload="false"
        drag
      >
        <el-icon class="el-icon--upload"><upload-filled /></el-icon>
        <div class="el-upload__text">将文件拖到此处，或<em>点击上传</em></div>
        <template #tip>
          <div class="el-upload__tip text-center">
            <div class="el-upload__tip">
              <el-checkbox
                v-model="upload.updateSupport"
              />是否更新已经存在的字段数据
            </div>
            <span>仅允许导入xls、xlsx格式文件。</span>
            <el-link
              type="primary"
              :underline="false"
              style="font-size: 12px; vertical-align: baseline"
              @click="importTemplate"
              >下载模板</el-link
            >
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

<script setup name="Field">
import { getToken, tokenKey } from "@/utils/auth";
import { listType, getType } from "@/api/ptms/protocol/type";
import {
  listField,
  getField,
  delField,
  addField,
  updateField,
} from "@/api/ptms/protocol/field";

const { proxy } = getCurrentInstance();
const { sys_yes_no } = proxy.useDict("sys_yes_no");
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");

const dataList = ref([]);
const open = ref(false);
const loading = ref(true);
const showSearch = ref(true);
const ids = ref([]);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const title = ref("");
const defaultProtocol = ref(0);
const defaultProtocolName = ref("");
const typeOptions = ref([]);
const route = useRoute();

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
  url: import.meta.env.VITE_APP_BASE_API + "/ptms/protocol/field/import/",
});

// 列显隐信息
const columns = ref([
  { key: 0, label: `字段名称`, visible: true },
  { key: 1, label: `字段描述`, visible: true },
  { key: 2, label: `SDX别名`, visible: true },
  { key: 3, label: `字段类型`, visible: false },
  { key: 4, label: `字段长度`, visible: false },
  { key: 5, label: `过滤条件`, visible: false },
  { key: 6, label: `是否解析`, visible: true },
  { key: 7, label: `是否通联`, visible: true },
  { key: 8, label: `是否筛选`, visible: true },
  { key: 9, label: `用例统计`, visible: true },
  { key: 10, label: `状态`, visible: true },
  { key: 11, label: `创建时间`, visible: true },
]);

// 字段标签回显样式
const listClassOptions = ref([
  { value: "default", label: "默认" },
  { value: "primary", label: "主要" },
  { value: "success", label: "成功" },
  { value: "info", label: "信息" },
  { value: "warning", label: "警告" },
  { value: "danger", label: "危险" },
]);

const data = reactive({
  form: {},
  queryParams: {
    protocol: undefined,
    name: undefined,
    sdx: undefined,
    desc: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  },
  rules: {
    name: [{ required: true, message: "字段名称不能为空", trigger: "blur" }],
    isjx: [
      { required: true, message: "字段是否解析不能为空", trigger: "blur" },
    ],
    istl: [
      { required: true, message: "字段是否通联不能为空", trigger: "blur" },
    ],
    issx: [
      { required: true, message: "字段是否筛选不能为空", trigger: "blur" },
    ],
  },
});

const { queryParams, form, rules } = toRefs(data);

/** 查询协议类型详细 */
function getTypes(id) {
  getType(id).then((response) => {
    queryParams.value.protocol = response.data.id;
    defaultProtocol.value = response.data.id;
    defaultProtocolName.value = response.data.name;
    getList();
  });
}

/** 查询协议类型列表 */
function getTypeList() {
  listType().then((response) => {
    typeOptions.value = response.data.rows;
  });
}
/** 查询协议字段列表 */
function getList() {
  loading.value = true;
  listField(queryParams.value).then((response) => {
    dataList.value = response.data.rows;
    total.value = response.data.total;
    loading.value = false;
  });
}
/** 取消按钮 */
function cancel() {
  open.value = false;
  reset();
}
/** 表单重置 */
function reset() {
  form.value = {
    id: undefined,
    protocol: undefined,
    name: undefined,
    sdx: undefined,
    type: undefined,
    length: undefined,
    tshark: undefined,
    desc: undefined,
    isjx: "Y",
    istl: "N",
    issx: "N",
    sort: 0,
    status: "0",
    remark: undefined,
  };
  proxy.resetForm("dataRef");
}
/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.page = 1;
  getList();
}
/** 返回按钮操作 */
function handleClose() {
  const obj = { path: "/ptms/protocol" };
  proxy.$tab.closeOpenPage(obj);
}
/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef");
  queryParams.value.protocol = defaultProtocol;
  handleQuery();
}
/** 新增按钮操作 */
function handleAdd() {
  reset();
  open.value = true;
  title.value = "添加协议字段";
  form.value.protocol = queryParams.value.protocol;
}
/** 多选框选中字段 */
function handleSelectionChange(selection) {
  ids.value = selection.map((item) => item.id);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}
/** 修改按钮操作 */
function handleUpdate(row) {
  reset();
  const id = row.id || ids.value;
  getField(id).then((response) => {
    form.value = response.data;
    open.value = true;
    title.value = "修改协议字段";
  });
}
/** 提交按钮 */
function submitForm() {
  proxy.$refs["dataRef"].validate((valid) => {
    if (valid) {
      if (form.value.id != undefined) {
        updateField(form.value).then((response) => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addField(form.value).then((response) => {
          proxy.$modal.msgSuccess("新增成功");
          open.value = false;
          getList();
        });
      }
    }
  });
}
/** 删除按钮操作 */
function handleDelete(row) {
  const ids = row.id || ids.value;
  proxy.$modal
    .confirm('是否确认删除字段编号为"' + ids + '"的字段项？')
    .then(function () {
      return delField(ids);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => {});
}
/** 导入按钮操作 */
function handleImport() {
  upload.title = "字段导入";
  upload.open = true;
}
/** 下载模板操作 */
function importTemplate() {
  proxy.download(
    "system/user/importTemplate",
    {},
    `user_template_${new Date().getTime()}.xlsx`
  );
}
/**文件上传中处理 */
const handleFileUploadProgress = (event, file, fileList) => {
  upload.isUploading = true;
};
/** 文件上传成功处理 */
const handleFileSuccess = (response, file, fileList) => {
  upload.open = false;
  upload.isUploading = false;
  proxy.$refs["uploadRef"].handleRemove(file);
  proxy.$alert(
    "<div style='overflow: auto;overflow-x: hidden;max-height: 70vh;padding: 10px 20px 0;'>" +
      response.msg +
      "</div>",
    "导入结果",
    { dangerouslyUseHTMLString: true }
  );
  getList();
};
/** 提交上传文件 */
function submitFileForm() {
  proxy.$refs["uploadRef"].submit();
}
/** 导出按钮操作 */
function handleExport() {
  proxy.download(
    "ptms/protocol/field/export/",
    {
      ...queryParams.value,
    },
    `field_data_${new Date().getTime()}.xlsx`
  );
}

getTypes(route.params && route.params.id);
getTypeList();
</script>
