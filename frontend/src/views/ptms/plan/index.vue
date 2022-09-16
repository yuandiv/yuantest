<template>
  <div class="app-container">
    <el-row :gutter="20">
      <!--对象搜索树型列表-->
      <el-col :span="4" :xs="24">
        <div class="head-container">
          <el-input
            v-model="fieldName"
            placeholder="请输入字段名称"
            clearable
            prefix-icon="Search"
            style="margin-bottom: 20px"
          />
        </div>
        <div class="tree-container">
          <el-tree
            :data="fieldOptions"
            :props="{ value: 'id', label: 'label', children: 'children' }"
            :filter-node-method="filterNode"
            ref="fieldTreeRef"
            highlight-current
            accordion
            empty-text="加载中，请稍候"
            @node-click="handleNodeClick"
          />
        </div>
      </el-col>

      <el-col :span="20" :xs="24">
        <!--对象搜索-->
        <el-form
          :model="queryParams"
          ref="queryRef"
          :inline="true"
          v-show="showSearch"
          label-width="68px"
        >
          <el-form-item label="计划编号" prop="number">
            <el-input
              v-model="queryParams.number"
              placeholder="请输入计划编号"
              clearable
              style="width: 240px"
              @keyup.enter="handleQuery"
            />
          </el-form-item>
          <el-form-item label="目标pcap" prop="pcap">
            <el-input
              v-model="queryParams.pcap"
              placeholder="请输入目标pcap路径"
              clearable
              style="width: 240px"
              @keyup.enter="handleQuery"
            />
          </el-form-item>
          <el-form-item label="状态" prop="status">
            <el-select
              v-model="queryParams.status"
              placeholder="计划状态"
              clearable
              style="width: 240px"
            >
              <el-option
                v-for="dict in sys_normal_disable"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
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
              v-hasPermi="['pfms:testcase:add']"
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
              v-hasPermi="['pfms:testcase:edit']"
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
              v-hasPermi="['pfms:testcase:remove']"
              >删除</el-button
            >
          </el-col>
          <el-col :span="1.5">
            <el-button
              type="info"
              plain
              icon="Download"
              @click="handleImport"
              v-hasPermi="['pfms:testcase:import']"
              >导入</el-button
            >
          </el-col>
          <el-col :span="1.5">
            <el-button
              type="warning"
              plain
              icon="Upload"
              @click="handleExport"
              v-hasPermi="['pfms:testcase:export']"
              >导出</el-button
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
          row-key="id"
          :data="testcaseList"
          @selection-change="handleSelectionChange"
        >
          <el-table-column
            type="selection"
            width="50"
            align="center"
            reserve-selection
          />
          <el-table-column
            label="计划编号"
            align="center"
            key="number"
            prop="number"
            v-if="columns[0].visible"
            :show-overflow-tooltip="true"
            sortable
          />
          <el-table-column
            label="协议名称"
            align="center"
            key="protoName"
            prop="protoName"
            v-if="columns[1].visible"
            :show-overflow-tooltip="true"
            sortable
          />
          <el-table-column
            label="字段名称"
            align="center"
            key="fieldName"
            prop="fieldName"
            v-if="columns[2].visible"
            :show-overflow-tooltip="true"
            sortable
          />
          <el-table-column
            label="期望值"
            align="center"
            key="expect"
            prop="expect"
            v-if="columns[3].visible"
            :show-overflow-tooltip="true"
            sortable
          />
          <el-table-column
            label="状态"
            align="center"
            key="status"
            v-if="columns[4].visible"
            sortable
          >
            <template #default="scope">
              <dict-tag
                :options="sys_normal_disable"
                :value="scope.row.status"
              />
            </template>
          </el-table-column>
          <el-table-column
            label="创建时间"
            align="center"
            prop="createTime"
            v-if="columns[5].visible"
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
              <el-tooltip content="修改" placement="top">
                <el-button
                  type="text"
                  icon="Edit"
                  @click="handleUpdate(scope.row)"
                  v-hasPermi="['pfms:testcase:edit']"
                ></el-button>
              </el-tooltip>
              <el-tooltip content="删除" placement="top">
                <el-button
                  type="text"
                  icon="Delete"
                  @click="handleDelete(scope.row)"
                  v-hasPermi="['pfms:testcase:remove']"
                ></el-button>
              </el-tooltip>
              <el-tooltip content="历史记录" placement="top">
                <el-button
                  type="text"
                  icon="Operation"
                  @click="handleTestLog(scope.row)"
                  v-hasPermi="['pfms:testcase:query']"
                ></el-button>
              </el-tooltip>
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
      </el-col>
    </el-row>

    <!-- 添加或修改计划配置对话框 -->
    <el-dialog :title="title" v-model="open" width="600px" append-to-body>
      <el-form
        :model="form"
        :rules="rules"
        ref="testcaseRef"
        label-width="80px"
      >
        <el-row>
          <el-col :span="12">
            <el-form-item label="字段名称" prop="field">
              <el-tree-select
                v-model="form.field"
                :data="fieldOptions"
                :props="{ value: 'id', label: 'label', children: 'children' }"
                value-key="id"
                placeholder="请选择字段名称"
                check-strictly
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="状态">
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
            <el-form-item label="计划编号" prop="number">
              <el-input v-model="form.number" placeholder="请输入计划编号" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="目标PCAP" prop="pcap">
              <el-input v-model="form.pcap" placeholder="请输入目标pcap路径" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="目标Rule" prop="rule">
              <el-input v-model="form.rule" placeholder="请输入目标rule路径" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="期望值">
              <el-input
                v-model="form.expect"
                type="textarea"
                placeholder="请输入期望值"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="备注">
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

    <!-- 导入对话框 -->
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
              />是否更新已经存在的计划数据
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

<script setup name="Testcase">
import { getToken, tokenKey } from "@/utils/auth";
import { treeselect } from "@/api/pfms/protocol/type";
import {
  listTestcase,
  delTestcase,
  getTestcase,
  updateTestcase,
  addTestcase,
} from "@/api/pfms/testcase";

const router = useRouter();
const { proxy } = getCurrentInstance();
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");

const testcaseList = ref([]);
const open = ref(false);
const loading = ref(true);
const showSearch = ref(true);
const ids = ref([]);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const title = ref("");
const dateRange = ref([]);
const fieldName = ref("");
const fieldOptions = ref(undefined);

/*** 计划导入参数 */
const upload = reactive({
  // 是否显示弹出层（计划导入）
  open: false,
  // 弹出层标题（计划导入）
  title: "",
  // 是否禁用上传
  isUploading: false,
  // 是否更新已经存在的计划数据
  updateSupport: 0,
  // 设置上传的请求头部
  headers: { Authorization: "Bearer " + getToken(tokenKey.access) },
  // 上传的地址
  url: import.meta.env.VITE_APP_BASE_API + "/pfms/testcase/import",
});

// 列显隐信息
const columns = ref([
  { key: 0, label: `计划编号`, visible: true },
  { key: 1, label: `协议名称`, visible: true },
  { key: 2, label: `字段名称`, visible: true },
  { key: 3, label: `期望值`, visible: true },
  { key: 4, label: `状态`, visible: true },
  { key: 5, label: `创建时间`, visible: true },
]);

const data = reactive({
  form: {},
  queryParams: {
    number: undefined,
    field: undefined,
    pcap: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  },
  rules: {
    field: [
      { required: true, message: "计划字段名称不能为空", trigger: "blur" },
    ],
  },
});

const { queryParams, form, rules } = toRefs(data);

/** 通过条件过滤节点  */
const filterNode = (value, data) => {
  if (!value) return true;
  return data.label.indexOf(value) !== -1;
};
/** 根据名称筛选字段树 */
watch(fieldName, (val) => {
  proxy.$refs["fieldTreeRef"].filter(val);
});
/** 查询字段下拉树结构 */
function getTreeselect() {
  treeselect().then((response) => {
    fieldOptions.value = response.data;
  });
}
/** 查询计划列表 */
function getList() {
  loading.value = true;
  listTestcase(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (response) => {
      loading.value = false;
      testcaseList.value = response.data.rows;
      total.value = response.data.total;
    }
  );
}
/** 节点单击事件 */
function handleNodeClick(data) {
  if (!data.children) {
    queryParams.value.field = data.id;
    handleQuery();
  }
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
/** 删除按钮操作 */
function handleDelete(row) {
  const ids = row.id || ids.value;
  proxy.$modal
    .confirm('是否确认删除计划编号为"' + ids + '"的数据项？')
    .then(function () {
      return delTestcase(ids);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => {});
}
/** 导出按钮操作 */
function handleExport() {
  proxy.download(
    "pfms/testcase/export",
    {
      ids,
    },
    `testcase_${new Date().getTime()}.xlsx`
  );
}
function handleStatusChange(row) {
  let text = row.status === "0" ? "启用" : "停用";
  proxy.$modal
    .confirm('确认要"' + text + '""' + row.field + '"计划吗?')
    .then(function () {
      return changeTestcaseStatus(row.id, row.status);
    })
    .then(() => {
      proxy.$modal.msgSuccess(text + "成功");
    })
    .catch(function () {
      row.status = row.status === "0" ? "1" : "0";
    });
}
/** 更多操作 */
function handleCommand(command, row) {
  switch (command) {
    case "handleAdd":
      handleAdd(row);
      break;
    case "handleUpdate":
      handleUpdate(row);
      break;
    case "handleDelete":
      handleDelete(row);
      break;
    case "handleTestLog":
      handleTestLog(row);
      break;
    default:
      break;
  }
}

/** 计划日志列表查询 */
function handleTestLog(row) {
  if (row.id) {
    router.push({
      path: "/pfms/log-testlog/index",
      query: { testcase: row.id },
    });
  }
}

/** 选择条数  */
function handleSelectionChange(selection) {
  ids.value = selection.map((item) => item.id);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}
/** 导入按钮操作 */
function handleImport() {
  upload.title = "计划导入";
  upload.open = true;
}
/** 下载模板操作 */
function importTemplate() {
  proxy.download(
    "pfms/testcase/importTemplate",
    {},
    `testcase_template_${new Date().getTime()}.xlsx`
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
/** 初始化部门数据 */
function initTreeData() {
  // 判断字段的数据是否存在，存在不获取，不存在则获取
  if (fieldOptions.value === undefined) {
    treeselect().then((response) => {
      fieldOptions.value = response.data;
    });
  }
}
/** 重置操作表单 */
function reset() {
  form.value = {
    id: undefined,
    number: undefined,
    field: undefined,
    pcap: undefined,
    expect: undefined,
    status: "0",
    remark: undefined,
  };
  proxy.resetForm("testcaseRef");
}
/** 取消按钮 */
function cancel() {
  open.value = false;
  reset();
}
/** 新增按钮操作 */
function handleAdd() {
  reset();
  initTreeData();
  getTestcase().then((response) => {
    open.value = true;
    title.value = "添加计划";
  });
}
/** 修改按钮操作 */
function handleUpdate(row) {
  reset();
  initTreeData();
  const id = row.id || ids.value;
  getTestcase(id).then((response) => {
    form.value = response.data;
    open.value = true;
    title.value = "修改计划";
  });
}
/** 提交按钮 */
function submitForm() {
  proxy.$refs["testcaseRef"].validate((valid) => {
    if (valid) {
      if (form.value.id != undefined) {
        updateTestcase(form.value).then((response) => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addTestcase(form.value).then((response) => {
          proxy.$modal.msgSuccess("新增成功");
          open.value = false;
          getList();
        });
      }
    }
  });
}

getTreeselect();
getList();
</script>
<style scoped>
.tree-container {
  height: 750px;
  display: block;
  overflow-y: scroll;
}
</style>