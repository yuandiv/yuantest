<template>
  <div>
    <div :loading="loading" class="app-container">
      <!--对象操作-->
      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="Close" @click="handleBack">
            返回
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="warning" plain icon="Edit" @click="handleEdit" v-hasPermi="['pms:req:edit']">修改
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="danger" plain icon="Delete" @click="handleDelete" v-hasPermi="['pms:req:remove']">删除
          </el-button>
        </el-col>
      </el-row>

      <!-- 信息展示 -->
      <el-row :gutter="10">
        <!-- 左侧详情展示 -->
        <el-col :lg="16" :xs="24">
          <div v-if="form.precondition">
            <el-card>
              <div class="card-header">
                <h4><strong>预置条件</strong></h4>
              </div>
              <div class="card-body">
                {{ form.precondition }}
              </div>
            </el-card>
            <br />
          </div>
          <div v-if="form.params">
            <el-card>
              <div class="card-header">
                <h4><strong>自动化参数</strong></h4>
              </div>
              <div class="card-body">
                {{ form.params }}
              </div>
            </el-card>
            <br />
          </div>
          <el-card>
            <div class="card-header">
              <h4><strong>用例步骤</strong></h4>
            </div>
            <div class="card-body">
              <el-table :data="form.steps" border style="width: 100%">
                <el-table-column prop="id" label="编号" width="60" />
                <el-table-column label="步骤" align="center" prop="step" :show-overflow-tooltip="true" />
                <el-table-column label="预期" align="center" prop="exp" :show-overflow-tooltip="true" />
              </el-table>
            </div>
          </el-card>
          <br />
          <el-card>
            <div class="card-header">
              <h4><strong>执行历史</strong></h4>
            </div>
            <div class="card-body">
              <el-table :data="records" border style="width: 100%">
                <el-table-column type="expand">
                  <template #default="props">
                    <div m="4">
                      <el-table :data="props.row.steps" border>
                        <el-table-column label="编号" prop="id" />
                        <el-table-column label="步骤" prop="step" />
                        <el-table-column label="预期值" prop="exp" />
                        <el-table-column label="版本" prop="version" />
                        <el-table-column label="测试结果" prop="result">
                          <template #default="scope">
                            <dict-tag :options="tms_tc_result" :value="scope.row.result" />
                          </template>
                        </el-table-column>
                        <el-table-column label="实际值" prop="actual" />
                      </el-table>
                    </div>
                  </template>
                </el-table-column>
                <el-table-column label="开始执行时间" prop="startTime" />
                <el-table-column label="结束执行时间" prop="endTime" />
                <el-table-column label="执行结果" prop="status">
                  <template #default="scope">
                    <dict-tag :options="tms_job_status" :value="scope.row.status" />
                  </template>
                </el-table-column>
              </el-table>
            </div>
          </el-card>
          <br />
          <el-card>
            <div class="card-header">
              <h4><strong>备注信息</strong></h4>
            </div>
            <div class="card-body">
              {{ form.remark }}
            </div>
          </el-card>
        </el-col>

        <!-- 右侧属性展示 -->
        <el-col :lg="8" :xs="8">
          <el-card>
            <el-tabs v-model="activeName">
              <el-tab-pane label="基本信息" name="1">
                <el-descriptions direction="vertical" :column="1" border>
                  <el-descriptions-item label="用例编号">{{
                      form.number
                  }}</el-descriptions-item>
                  <el-descriptions-item label="用例名称">{{
                      form.name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="所属产品">{{
                      form.product_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="所属模块">{{
                      form.module_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="用例类型">
                    <dict-tag :options="tms_tc_type" :value="form.type" />
                  </el-descriptions-item>
                  <el-descriptions-item label="用例级别">
                    <dict-tag :options="sys_priority_level" :value="form.level" />
                  </el-descriptions-item>
                  <el-descriptions-item label="适用阶段">
                    <dict-tag :options="tms_tc_stage" :value="form.stage" />
                  </el-descriptions-item>
                  <el-descriptions-item label="是否可自动化">
                    <dict-tag :options="sys_yes_no" :value="form.isauto" />
                  </el-descriptions-item>
                  <el-descriptions-item label="创建人">{{
                      form.creator_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="创建时间">{{
                      form.create_time
                  }}</el-descriptions-item>
                  <el-descriptions-item label="状态">
                    <dict-tag :options="sys_normal_disable" :value="form.status" />
                  </el-descriptions-item>
                </el-descriptions>
              </el-tab-pane>
              <el-tab-pane label="相关信息" name="2">
                <el-descriptions direction="vertical" :column="1" border>
                  <el-descriptions-item label="关联需求">{{
                      form.reqs
                  }}</el-descriptions-item>
                  <el-descriptions-item label="关联用例">{{
                      form.tcs
                  }}</el-descriptions-item>
                  <el-descriptions-item label="关联缺陷" :span="2">{{
                      form.bugs
                  }}</el-descriptions-item>
                </el-descriptions>
              </el-tab-pane>
            </el-tabs>
          </el-card>
          <br />
          <el-card>
            <div class="card-header">
              <h4><strong>历史记录</strong></h4>
            </div>
            <div class="card-body">
              <span>1、用例描述</span>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <!-- 添加或修改对话框 -->
    <au-case :id="id" v-model="open" :title="title" :operType="operType" :getMethod="getTestCase"
      :updateMethod="updateTestCase" @submited="submited" @close="open = false">
    </au-case>
  </div>
</template>

<script setup name="TestCaseInfo">
import { getTestCase, updateTestCase, delTestCase } from "@/api/tms/testcase";
import { listTestRecord } from "@/api/tms/job/testlog";
import AuCase from "./components/AuCase";

const { proxy } = getCurrentInstance();
const {
  sys_normal_disable,
  sys_priority_level,
  tms_tc_type,
  tms_tc_stage,
  sys_yes_no,
  tms_job_status,
  tms_tc_result,
} = proxy.useDict(
  "sys_normal_disable",
  "sys_priority_level",
  "tms_tc_type",
  "tms_tc_stage",
  "sys_yes_no",
  "tms_job_status",
  "tms_tc_result"
);

const id = ref(null);
const open = ref(false);
const title = ref("");
const loading = ref(false);
const records = ref([]);
const operType = ref("update");
const activeName = ref("1");

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

/** 获取缺陷详情 */
function getInfo() {
  loading.value = true;
  const id = proxy.$route.params.id;
  getTestCase(id).then((response) => {
    form.value = response.data;
    listTestRecord({ testcase: form.value.id }).then((res) => {
      records.value = res.data;
      loading.value = false;
    });
  });
}

/** 返回操作 */
function handleBack() {
  proxy.$router.back();
}

/** 修改操作 */
function handleEdit() {
  id.value = form.value.id;
  open.value = true;
  title.value = "修改用例";
}

/** 删除按钮操作 */
function handleDelete() {
  proxy.$modal
    .confirm('是否确认删除用例编号为"' + form.value.number + '"的数据项?')
    .then(() => {
      return delTestCase(form.value.id);
    })
    .then(() => {
      proxy.$modal.msgSuccess("删除成功");
      handleBack();
    })
    .catch(() => { });
}

/** 添加/修改对象后触发事件 */
function submited() {
  getInfo();
}
getInfo();
</script>
