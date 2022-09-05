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
      <el-form-item label="版本名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入版本名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>

      <el-form-item label="版本类型" prop="type">
        <el-input
          v-model="queryParams.type"
          placeholder="请输入版本类型"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="版本状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="请选择版本状态"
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
          v-hasPermi="['ptms:version:add']"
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
          v-hasPermi="['ptms:version:edit']"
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
          v-hasPermi="['ptms:version:remove']"
          >删除</el-button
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
      :data="versionList"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column
        label="版本名称"
        align="center"
        prop="name"
        v-if="columns[1].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="版本类型"
        align="center"
        prop="type"
        v-if="columns[2].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="ptms_version_type" :value="scope.row.type" />
        </template>
      </el-table-column>
      <el-table-column
        label="迭代统计"
        align="center"
        v-if="columns[4].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="'/ptms/product-iterate/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.fieldCount }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="缺陷统计"
        align="center"
        v-if="columns[5].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="'/ptms/product-bug/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.fieldCount }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="版本描述"
        align="center"
        prop="desc"
        v-if="columns[6].visible"
        :show-overflow-tooltip="true"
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
          <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column
        label="创建时间"
        align="center"
        prop="createTime"
        v-if="columns[8].visible"
        sortable
        width="160"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
        </template>
      </el-table-column>

      <el-table-column
        label="备注"
        align="center"
        prop="remark"
        v-if="columns[9].visible"
        :show-overflow-tooltip="true"
        sortable
      />

      <el-table-column
        label="操作"
        align="center"
        width="200"
        class-name="small-padding fixed-width"
      >
        <template #default="scope">
          <el-tooltip content="修改" placement="top">
            <el-button
              type="text"
              icon="Edit"
              @click="handleUpdate(scope.row)"
              v-hasPermi="['ptms:version:edit']"
            ></el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              type="text"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['ptms:version:remove']"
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

    <!-- 添加或修改定时版本对话框 -->
    <el-dialog :title="title" v-model="open" width="800px" append-to-body>
      <el-form
        ref="versionRef"
        :model="form"
        :rules="rules"
        label-width="120px"
      >
        <el-row>
          <el-col :span="12">
            <el-form-item label="版本名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入版本名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="版本类型" prop="type">
              <el-select
                v-model="form.type"
                placeholder="请选择版本类型"
                clearable
              >
                <el-option
                  v-for="dict in ptms_version_type"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-form-item label="版本描述" prop="desc">
          <el-input
            v-model="form.desc"
            type="textarea"
            placeholder="请输入版本描述"
          ></el-input>
        </el-form-item>

        <el-form-item label="备注" prop="remark">
          <el-input
            v-model="form.remark"
            type="textarea"
            placeholder="请输入内容"
          ></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="Version">
import {
  listVersion,
  getVersion,
  delVersion,
  addVersion,
  updateVersion,
} from "@/api/ptms/version";

const router = useRouter();
const { proxy } = getCurrentInstance();
const { ptms_version_type, sys_normal_disable } = proxy.useDict(
  "ptms_version_type",
  "sys_normal_disable"
);

const versionList = ref([]);
const open = ref(false);
const loading = ref(true);
const showSearch = ref(true);
const ids = ref([]);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const dateRange = ref([]);
const title = ref("");

// 列显隐信息
const columns = ref([
  { key: 0, label: `版本编号`, visible: true },
  { key: 1, label: `版本名称`, visible: true },
  { key: 2, label: `版本类型`, visible: true },
  { key: 3, label: `版本统计`, visible: true },
  { key: 4, label: `迭代统计`, visible: true },
  { key: 5, label: `缺陷统计`, visible: true },
  { key: 6, label: `版本描述`, visible: false },
  { key: 7, label: `状态`, visible: true },
  { key: 8, label: `创建时间`, visible: true },
  { key: 9, label: `备注`, visible: false },
]);

const data = reactive({
  form: {},
  queryParams: {
    page: 1,
    limit: 10,
    name: undefined,
    number: undefined,
    status: undefined,
  },
  rules: {
    name: [{ required: true, message: "版本名称不能为空", trigger: "blur" }],
    number: [{ required: true, message: "版本编号不能为空", trigger: "blur" }],
    type: [{ required: true, message: "版本类型不能为空", trigger: "blur" }],
  },
});

const { queryParams, form, rules } = toRefs(data);

/** 查询定时版本列表 */
function getList() {
  loading.value = true;
  listVersion(proxy.addDateRange(queryParams.value, dateRange.value)).then(
    (response) => {
      versionList.value = response.data.rows;
      total.value = response.data.total;
      loading.value = false;
    }
  );
}

/** 版本类型字典翻译 */
function versionTypeFormat(row, column) {
  return proxy.selectDictLabel(ptms_version_type.value, row.type);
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
    name: undefined,
    type: undefined,
    desc: undefined,
    remark: undefined,
  };
  proxy.resetForm("versionRef");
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
// 多选框选中数据
function handleSelectionChange(selection) {
  ids.value = selection.map((item) => item.id);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}
// 更多操作触发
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
    default:
      break;
  }
}

/** 版本日志列表查询 */
function handleVersionLog(row) {
  if (row.id) {
    router.push({ path: "/ptms/log", query: { job: row.id } });
  }
}

/** 新增按钮操作 */
function handleAdd() {
  reset();
  open.value = true;
  title.value = "添加版本";
}

/** 修改按钮操作 */
function handleUpdate(row) {
  reset();
  const id = row.id || ids.value;
  getVersion(id).then((response) => {
    form.value = response.data;
    open.value = true;
    title.value = "修改版本";
  });
}
/** 提交按钮 */
function submitForm() {
  proxy.$refs["versionRef"].validate((valid) => {
    if (valid) {
      if (form.value.id != undefined) {
        updateVersion(form.value).then((response) => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addVersion(form.value).then((response) => {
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
    .confirm('是否确认删除定时版本编号为"' + ids + '"的数据项?')
    .then(function () {
      return delVersion(ids);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => {});
}

getList();
</script>