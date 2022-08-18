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
      <el-form-item label="任务名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入任务名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="任务类型" prop="group">
        <el-select
          v-model="queryParams.group"
          placeholder="请选择任务类型"
          clearable
        >
          <el-option
            v-for="dict in sys_job_group"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="任务状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="请选择任务状态"
          clearable
        >
          <el-option
            v-for="dict in sys_job_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="执行时间" style="width: 308px">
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
          v-hasPermi="['ptms:job:add']"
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
          v-hasPermi="['ptms:job:edit']"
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
          v-hasPermi="['ptms:job:remove']"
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
      :data="jobList"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column
        label="任务编号"
        width="100"
        align="center"
        prop="id"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="任务名称"
        align="center"
        prop="name"
        v-if="columns[1].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="任务类型"
        align="center"
        prop="group"
        v-if="columns[2].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="sys_job_group" :value="scope.row.group" />
        </template>
      </el-table-column>
      <el-table-column
        label="状态"
        align="center"
        prop="status"
        v-if="columns[3].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="sys_job_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column
        label="执行参数"
        align="center"
        prop="params"
        v-if="columns[4].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="进度"
        align="center"
        v-if="columns[5].visible"
        sortable
      >
        <template #default="scope">
          <el-progress :percentage="scope.row.percentage" />
        </template>
      </el-table-column>
      <el-table-column
        label="创建时间"
        align="center"
        prop="createTime"
        v-if="columns[6].visible"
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
        v-if="columns[7].visible"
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
              v-hasPermi="['ptms:job:edit']"
            ></el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              type="text"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['ptms:job:remove']"
            ></el-button>
          </el-tooltip>
          <el-tooltip content="执行" placement="top">
            <el-button
              type="text"
              icon="CaretRight"
              @click="handleRun(scope.row)"
              v-hasPermi="['ptms:job:run']"
            ></el-button>
          </el-tooltip>
          <el-tooltip content="任务详细" placement="top">
            <el-button
              type="text"
              icon="View"
              @click="handleView(scope.row)"
              v-hasPermi="['ptms:job:query']"
            ></el-button>
          </el-tooltip>
          <el-tooltip content="执行日志" placement="top">
            <el-button
              type="text"
              icon="Operation"
              @click="handleJobLog(scope.row)"
              v-hasPermi="['ptms:job:query']"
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

    <!-- 添加或修改定时任务对话框 -->
    <el-dialog :title="title" v-model="open" width="800px" append-to-body>
      <el-form ref="jobRef" :model="form" :rules="rules" label-width="120px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="任务名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入任务名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="任务类型" prop="group">
              <el-select
                @change="jobGroupSelectChange"
                v-model="form.group"
                placeholder="请选择"
              >
                <el-option
                  v-for="dict in sys_job_group"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                ></el-option>
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row v-if="analysis">
          <el-col :span="12">
            <el-form-item label="按行匹配" prop="isline">
              <el-select
                v-model="form.isline"
                placeholder="是否按行匹配"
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
          </el-col>
          <el-col :span="12">
            <el-form-item label="动态匹配" prop="isdt">
              <el-select
                v-model="form.isdt"
                placeholder="是否动态匹配"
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
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="24">
            <el-form-item prop="cases">
              <template #label>
                <span>
                  执行用例
                  <el-tooltip placement="top">
                    <template #content>
                      <div>
                        测试用例示例：AAA_BBB_CCC_001,AAA_BBB_DDD_001
                        <br />参数说明：多个参数用英文“,”隔开
                      </div>
                    </template>
                    <el-icon><question-filled /></el-icon>
                  </el-tooltip>
                </span>
              </template>
              <el-input
                v-model="form.cases"
                type="textarea"
                placeholder="请输入测试用例，如：AAA_BBB_CCC_001,AAA_BBB_DDD_001"
              />
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="24">
            <el-form-item prop="env">
              <template #label>
                <span>
                  执行环境
                  <el-tooltip placement="top">
                    <template #content>
                      <div>
                        执行环境示例：{"host":"XXX","post":"XXX","username":"XXX","password":"XXX"}
                        <br />参数说明：参数请采用JSON格式
                      </div>
                    </template>
                    <el-icon><question-filled /></el-icon>
                  </el-tooltip>
                </span>
              </template>
              <el-input
                v-model="form.env"
                placeholder='请输入执行环境，如：{"host":"XXX","post":"XXX","username":"XXX","password":"XXX"}'
              />
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="24">
            <el-form-item prop="product">
              <template #label>
                <span>
                  产品参数
                  <el-tooltip placement="top">
                    <template #content>
                      <div>
                        产品参数示例：{"ppath":"XXXX"}
                        <br />参数说明：参数请采用JSON格式
                      </div>
                    </template>
                    <el-icon><question-filled /></el-icon>
                  </el-tooltip>
                </span>
              </template>
              <el-input
                v-model="form.product"
                type="textarea"
                placeholder='请输入产品参数，如：{"ppath":"XXXX"}'
              />
            </el-form-item>
          </el-col>
        </el-row>

        <el-row v-if="analysis">
          <el-col :span="24">
            <el-form-item prop="params">
              <template #label>
                <span>
                  比对参数
                  <el-tooltip placement="top">
                    <template #content>
                      <div>
                        比对参数示例：{"ignore_string_case":False,"ignore_order":False}
                        <br />参数说明：参数请采用JSON格式
                      </div>
                    </template>
                    <el-icon><question-filled /></el-icon>
                  </el-tooltip>
                </span>
              </template>
              <el-input
                v-model="form.params"
                type="textarea"
                placeholder='请输入执行参数，如：{"ignore_string_case":False,"ignore_order":False}'
              />
            </el-form-item>
          </el-col>
        </el-row>

        <el-row v-if="analysis">
          <el-col :span="24">
            <el-form-item prop="target">
              <template #label>
                <span>
                  目标路径
                  <el-tooltip placement="top">
                    <template #content>
                      <div>
                        目标路径示例：C:/school/logs/
                        <br />参数说明：仅在离线模式下使用
                      </div>
                    </template>
                    <el-icon><question-filled /></el-icon>
                  </el-tooltip>
                </span>
              </template>
              <el-input
                v-model="form.target"
                placeholder="请输入目标路径，如：C:/school/logs/"
              />
            </el-form-item>
          </el-col>
        </el-row>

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

    <!-- 任务日志详细 -->
    <el-dialog title="任务详细" v-model="openView" width="700px" append-to-body>
      <el-form :model="form" label-width="120px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="任务编号：">{{ form.id }}</el-form-item>
            <el-form-item label="任务名称：">{{ form.name }}</el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="任务类型：">{{
              jobGroupFormat(form)
            }}</el-form-item>
            <el-form-item label="创建时间：">{{
              form.createTime
            }}</el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="任务状态：">
              <div v-if="form.status == 0">正常</div>
              <div v-else-if="form.status == 1">失败</div>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="是否并发：">
              <div v-if="form.concurrent == 0">允许</div>
              <div v-else-if="form.concurrent == 1">禁止</div>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="执行策略：">
              <div v-if="form.misfirePolicy == 0">默认策略</div>
              <div v-else-if="form.misfirePolicy == 1">立即执行</div>
              <div v-else-if="form.misfirePolicy == 2">执行一次</div>
              <div v-else-if="form.misfirePolicy == 3">放弃执行</div>
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="openView = false">关 闭</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="Job">
import {
  listJob,
  getJob,
  delJob,
  addJob,
  updateJob,
  runJob,
} from "@/api/ptms/job";

const router = useRouter();
const { proxy } = getCurrentInstance();
const { sys_job_group, sys_job_status, sys_yes_no } = proxy.useDict(
  "sys_job_group",
  "sys_job_status",
  "sys_yes_no"
);

const jobList = ref([]);
const open = ref(false);
const loading = ref(true);
const showSearch = ref(true);
const ids = ref([]);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const dateRange = ref([]);
const title = ref("");
const openView = ref(false);
const analysis = ref(false);

// 列显隐信息
const columns = ref([
  { key: 0, label: `任务编号`, visible: true },
  { key: 1, label: `任务名称`, visible: true },
  { key: 2, label: `任务类型`, visible: true },
  { key: 3, label: `状态`, visible: true },
  { key: 4, label: `执行参数`, visible: false },
  { key: 5, label: `进度`, visible: true },
  { key: 6, label: `创建时间`, visible: true },
  { key: 7, label: `备注`, visible: false },
]);

const data = reactive({
  form: {},
  queryParams: {
    page: 1,
    limit: 10,
    name: undefined,
    group: undefined,
    status: undefined,
  },
  rules: {
    name: [{ required: true, message: "任务名称不能为空", trigger: "blur" }],
    group: [{ required: true, message: "任务类型不能为空", trigger: "blur" }],
    cases: [{ required: true, message: "执行用例不能为空", trigger: "blur" }],
    env: [{ required: true, message: "执行环境不能为空", trigger: "blur" }],
  },
});

const { queryParams, form, rules } = toRefs(data);

/** 查询定时任务列表 */
function getList() {
  loading.value = true;
  listJob(proxy.addDateRange(queryParams.value, dateRange.value)).then((response) => {
    jobList.value = response.data.rows;
    total.value = response.data.total;
    loading.value = false;
  });
}

/** 查询定时任务列表 */
function refreshList() {
  listJob(queryParams.value).then((response) => {
    jobList.value = response.data.rows;
    total.value = response.data.total;
  });
}

/** 任务类型字典翻译 */
function jobGroupFormat(row, column) {
  return proxy.selectDictLabel(sys_job_group.value, row.group);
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
    group: undefined,
    isline: "Y",
    isdt: "N",
    params: undefined,
    cases: undefined,
    env: undefined,
    product: undefined,
    target: undefined,
    remark: undefined,
  };
  proxy.resetForm("jobRef");
}
/** 开始定时更新表格数据 ，间隔3秒*/
let nIntervId;
function refreshTable() {
  if (!nIntervId) {
    nIntervId = setInterval(refreshList, 2000);
  }
}
/** 取消定时更新表格数据*/
function stopRefreshTable() {
  clearInterval(nIntervId);
  nIntervId = null;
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
    case "handleRun":
      handleRun(row);
      break;
    case "handleView":
      handleView(row);
      break;
    case "handleJobLog":
      handleJobLog(row);
      break;
    default:
      break;
  }
}

/* 立即执行一次 */
function handleRun(row) {
  proxy.$modal
    .confirm('确认要立即执行一次"' + row.name + '"任务吗?')
    .then(function () {
      refreshTable();
      runJob(row).then(() => {
        setTimeout(function () {
          stopRefreshTable();
        }, 2000);
      });
    })
    .then(() => {
      proxy.$modal.msgSuccess("执行成功");
    })
    .catch((err) => {
      proxy.$modal.msgError(`执行失败：${err}`);
    });
}
/** 任务详细信息 */
function handleView(row) {
  getJob(row.id).then((response) => {
    form.value = response.data;
    openView.value = true;
  });
}

/** 任务日志列表查询 */
function handleJobLog(row) {
  if (row.id) {
    router.push({ path: "/ptms/log", query: { job: row.id } });
  }
}
/** 新增按钮操作 */
function handleAdd() {
  reset();
  open.value = true;
  title.value = "添加任务";
}
/** 修改按钮操作 */
function handleUpdate(row) {
  reset();
  const id = row.id || ids.value;
  getJob(id).then((response) => {
    form.value = response.data;
    open.value = true;
    title.value = "修改任务";
  });
}
/** 提交按钮 */
function submitForm() {
  proxy.$refs["jobRef"].validate((valid) => {
    if (valid) {
      if (form.value.id != undefined) {
        updateJob(form.value).then((response) => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addJob(form.value).then((response) => {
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
    .confirm('是否确认删除定时任务编号为"' + ids + '"的数据项?')
    .then(function () {
      return delJob(ids);
    })
    .then(() => {
      getList();
      proxy.$modal.msgSuccess("删除成功");
    })
    .catch(() => {});
}
/** 任务分组选中值发生变化时触发事件 */
function jobGroupSelectChange(value) {
  if (value == "0") {
    analysis.value = true;
  } else {
    analysis.value = false;
  }
}

getList();
</script>

<style scoped>
.progress-container .el-progress--line {
  margin-bottom: 15px;
  width: 10px;
}
.progress-container .el-progress--circle {
  margin-right: 15px;
  width: 1200px;
}
</style>