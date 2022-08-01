<template>
   <div class="app-container">
      <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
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
         <el-form-item label="字段标签" prop="label">
            <el-input
               v-model="queryParams.label"
               placeholder="请输入字段标签"
               clearable
               @keyup.enter="handleQuery"
            />
         </el-form-item>
         <el-form-item label="状态" prop="status">
            <el-select v-model="queryParams.status" placeholder="字段状态" clearable>
               <el-option
                  v-for="dict in sys_normal_disable"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
               />
            </el-select>
         </el-form-item>
         <el-form-item>
            <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
            <el-button icon="Refresh" @click="resetQuery">重置</el-button>
         </el-form-item>
      </el-form>

      <el-row :gutter="10" class="mb8">
         <el-col :span="1.5">
            <el-button
               type="primary"
               plain
               icon="Plus"
               @click="handleAdd"
               v-hasPermi="['ptms:protocol:add']"
            >新增</el-button>
         </el-col>
         <el-col :span="1.5">
            <el-button
               type="success"
               plain
               icon="Edit"
               :disabled="single"
               @click="handleUpdate"
               v-hasPermi="['ptms:protocol:edit']"
            >修改</el-button>
         </el-col>
         <el-col :span="1.5">
            <el-button
               type="danger"
               plain
               icon="Delete"
               :disabled="multiple"
               @click="handleDelete"
               v-hasPermi="['ptms:protocol:remove']"
            >删除</el-button>
         </el-col>
         <el-col :span="1.5">
            <el-button
               type="warning"
               plain
               icon="Download"
               @click="handleExport"
               v-hasPermi="['ptms:protocol:export']"
            >导出</el-button>
         </el-col>
         <el-col :span="1.5">
            <el-button
               type="warning"
               plain
               icon="Close"
               @click="handleClose"
            >关闭</el-button>
         </el-col>
         <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
      </el-row>

      <el-table v-loading="loading" :data="dataList" @selection-change="handleSelectionChange">
         <el-table-column type="selection" width="55" align="center" />
         <el-table-column label="字段名称" align="center" prop="name" />
         <el-table-column label="字段类型" align="center" prop="type" />
         <el-table-column label="字段长度" align="center" prop="length" />
         <el-table-column label="过滤条件" align="center" prop="tshark" />
         <el-table-column label="字段标签" align="center" prop="label">
            <template #default="scope">
               <span v-if="scope.row.tagType == '' || scope.row.tagType == 'default'">{{ scope.row.label }}</span>
               <el-tag v-else :type="scope.row.tagType == 'primary' ? '' : scope.row.tagType">{{ scope.row.label }}</el-tag>
            </template>
         </el-table-column>
         <el-table-column label="是否通联" align="center" prop="istl" >
            <template #default="scope">
               <dict-tag :options="sys_yes_no" :value="scope.row.istl" />
            </template>
         </el-table-column>
         <el-table-column label="是否筛选" align="center" prop="issx" >
            <template #default="scope">
               <dict-tag :options="sys_yes_no" :value="scope.row.issx" />
            </template>
         </el-table-column>
         <el-table-column label="状态" align="center" prop="status">
            <template #default="scope">
               <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
            </template>
         </el-table-column>
         <el-table-column label="创建时间" align="center" prop="createTime" width="180">
            <template #default="scope">
               <span>{{ parseTime(scope.row.createTime) }}</span>
            </template>
         </el-table-column>
         <el-table-column label="操作" align="center" width="150" class-name="small-padding fixed-width">
            <template #default="scope">
               <el-button
                  type="text"
                  icon="Edit"
                  @click="handleUpdate(scope.row)"
                  v-hasPermi="['system:dict:edit']"
               >修改</el-button>
               <el-button
                  type="text"
                  icon="Delete"
                  @click="handleDelete(scope.row)"
                  v-hasPermi="['system:dict:remove']"
               >删除</el-button>
            </template>
         </el-table-column>
      </el-table>

      <pagination
         v-show="total > 0"
         :total="total"
         v-model:page="queryParams.page"
         v-model:limit="queryParams.limit"
         @pagination="getList"
      />

      <!-- 添加或修改参数配置对话框 -->
      <el-dialog :title="title" v-model="open" width="500px" append-to-body>
         <el-form ref="dataRef" :model="form" :rules="rules" label-width="80px">
            <el-form-item label="协议名称">
               <el-input v-model="defaultProtocolName" :disabled="true" />
            </el-form-item>
            <el-form-item label="字段名称" prop="name">
               <el-input v-model="form.name" placeholder="请输入字段名称" />
            </el-form-item>
            <el-form-item label="字段类型" prop="type">
               <el-input v-model="form.type" placeholder="请输入字段类型" />
            </el-form-item>
            <el-form-item label="字段长度" prop="length">
               <el-input v-model="form.length" placeholder="请输入字段长度" />
            </el-form-item>
            <el-form-item label="过滤条件" prop="tshark">
               <el-input v-model="form.tshark" placeholder="请输入过滤条件" />
            </el-form-item>
            <el-form-item label="字段标签" prop="label">
               <el-input v-model="form.label" placeholder="请输入字段标签" />
            </el-form-item>
            <el-form-item label="显示排序" prop="sort">
               <el-input-number v-model="form.sort" controls-position="right" :min="0" />
            </el-form-item>
            <el-form-item label="回显样式" prop="tagType">
               <el-select v-model="form.tagType">
                  <el-option
                     v-for="item in listClassOptions"
                     :key="item.value"
                     :label="item.label + '(' + item.value + ')'"
                     :value="item.value"
                  ></el-option>
               </el-select>
            </el-form-item>
            <el-form-item label="是否通联" prop="istl">
               <el-radio-group v-model="form.istl">
                  <el-radio
                     v-for="dict in sys_yes_no"
                     :key="dict.value"
                     :label="dict.value"
                  >{{ dict.label }}</el-radio>
               </el-radio-group>
            </el-form-item>
            <el-form-item label="是否筛选" prop="issx">
               <el-radio-group v-model="form.issx">
                  <el-radio
                     v-for="dict in sys_yes_no"
                     :key="dict.value"
                     :label="dict.value"
                  >{{ dict.label }}</el-radio>
               </el-radio-group>
            </el-form-item>
            <el-form-item label="状态" prop="status">
               <el-radio-group v-model="form.status">
                  <el-radio
                     v-for="dict in sys_normal_disable"
                     :key="dict.value"
                     :label="dict.value"
                  >{{ dict.label }}</el-radio>
               </el-radio-group>
            </el-form-item>
            <el-form-item label="备注" prop="remark">
               <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"></el-input>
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

<script setup name="Field">
import { listType, getType } from "@/api/ptms/protocol/type";
import { listField, getField, delField, addField, updateField } from "@/api/ptms/protocol/field";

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
// 字段标签回显样式
const listClassOptions = ref([
  { value: "default", label: "默认" }, 
  { value: "primary", label: "主要" }, 
  { value: "success", label: "成功" },
  { value: "info", label: "信息" },
  { value: "warning", label: "警告" },
  { value: "danger", label: "危险" }
]);

const data = reactive({
  form: {},
  queryParams: {
    protocol:undefined,
    name: undefined,
    type: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  },
  rules: {
    name: [{ required: true, message: "字段标签不能为空", trigger: "blur" }],
    istl: [{ required: true, message: "字段键值不能为空", trigger: "blur" }],
    issx: [{ required: true, message: "字段顺序不能为空", trigger: "blur" }]
  }
});

const { queryParams, form, rules } = toRefs(data);

/** 查询协议类型详细 */
function getTypes(id) {
  getType(id).then(response => {
    queryParams.value.protocol = response.data.id;
    defaultProtocol.value = response.data.id;
    defaultProtocolName.value = response.data.name
    getList();
  });
}

/** 查询协议类型列表 */
function getTypeList() {
  listType().then(response => {
    typeOptions.value = response.data.rows;
    console.log(typeOptions.value)
  });
}
/** 查询协议字段列表 */
function getList() {
  loading.value = true;
  listField(queryParams.value).then(response => {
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
    type: undefined,
    length: undefined,
    tshark: undefined,
    label: undefined,
    tagClass: undefined,
    tagType: "default",
    istl: "1",
    issx: "1",
    sort: 0,
    status: "0",
    remark: undefined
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
  form.value.protocol = queryParams.value.name;
}
/** 多选框选中字段 */
function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.id);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}
/** 修改按钮操作 */
function handleUpdate(row) {
  reset();
  const id = row.id || ids.value;
  getField(id).then(response => {
    form.value = response.data;
    open.value = true;
    title.value = "修改协议字段";
  });
}
/** 提交按钮 */
function submitForm() {
  proxy.$refs["dataRef"].validate(valid => {
    if (valid) {
      if (form.value.id != undefined) {
        updateField(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addField(form.value).then(response => {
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
  proxy.$modal.confirm('是否确认删除字段编号为"' + ids + '"的字段项？').then(function() {
    return delField(ids);
  }).then(() => {
    getList();
    proxy.$modal.msgSuccess("删除成功");
  }).catch(() => {});
}
/** 导出按钮操作 */
function handleExport() {
  proxy.download("system/dict/data/export", {
    ...queryParams.value
  }, `dict_data_${new Date().getTime()}.xlsx`);
}

getTypes(route.params && route.params.id);
getTypeList();
</script>
