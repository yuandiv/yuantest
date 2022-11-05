<template>
  <div>
    <div :loading="loading" class="app-container">
      <!--对象操作-->
      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="Close" @click="handleReturn">
            返回
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="warning"
            plain
            icon="Edit"
            @click="handleEdit"
            v-hasPermi="['pms:req:edit']"
            >修改
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="danger"
            plain
            icon="Delete"
            @click="handleDelete"
            v-hasPermi="['pms:req:remove']"
            >删除
          </el-button>
        </el-col>
      </el-row>

      <!-- 信息展示 -->
      <el-row :gutter="10">
        <!-- 左侧详情展示 -->
        <el-col :lg="16" :xs="24">
          <el-card>
            <div class="card-header">
              <h4><strong>缺陷描述</strong></h4>
            </div>
            <div class="card-body">
              {{ form.desc }}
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
                  <el-descriptions-item label="缺陷编号">{{
                    form.number
                  }}</el-descriptions-item>
                  <el-descriptions-item label="缺陷名称">{{
                    form.name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="所属产品">{{
                    form.product_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="所属模块">{{
                    form.module_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="影响版本">{{
                    form.impactVer_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="缺陷类型">{{
                    proxy.selectDictLabel(tms_bug_type, form.type)
                  }}</el-descriptions-item>
                  <el-descriptions-item label="严重性">{{
                    proxy.selectDictLabel(sys_gravity_level, form.gravity)
                  }}</el-descriptions-item>
                  <el-descriptions-item label="优先级">{{
                    proxy.selectDictLabel(sys_priority_level, form.priority)
                  }}</el-descriptions-item>
                  <el-descriptions-item label="期望解决时间">{{
                    form.expClosedTime
                  }}</el-descriptions-item>
                  <el-descriptions-item label="是否线上缺陷">{{
                    proxy.selectDictLabel(sys_yes_no, form.isOnline)
                  }}</el-descriptions-item>
                  <el-descriptions-item label="创建人">{{
                    form.creator_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="创建时间">{{
                    form.create_time
                  }}</el-descriptions-item>
                  <el-descriptions-item label="状态">{{
                    proxy.selectDictLabel(sys_normal_disable, form.status)
                  }}</el-descriptions-item>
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
              <span>1、缺陷描述</span>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <!-- 添加或修改对话框 -->
    <add-bug
      :id="id"
      :open="open"
      :title="title"
      :operType="operType"
      @afterSumbit="afterSumbit"
      @beforeClose="beforeClose"
    >
    </add-bug>
  </div>
</template>
<script setup name="BugInfo">
import { getBug, delBug } from "@/api/tms/bug";
import AddBug from "./components/AddBug";

const { proxy } = getCurrentInstance();
const {
  sys_normal_disable,
  sys_priority_level,
  sys_gravity_level,
  tms_bug_type,
  sys_yes_no,
} = proxy.useDict(
  "sys_normal_disable",
  "sys_priority_level",
  "sys_gravity_level",
  "tms_bug_type",
  "sys_yes_no"
);

const id = ref(null);
const open = ref(false);
const title = ref("");
const loading = ref(false);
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
  getBug(id).then((response) => {
    form.value = response.data;
    loading.value = false;
  });
}

/** 返回操作 */
function handleReturn() {
  const obj = { path: "/tms/bug" };
  proxy.$tab.closeOpenPage(obj);
}

/** 修改操作 */
function handleEdit() {
  id.value = form.value.id;
  open.value = true;
  title.value = "修改缺陷";
}

/** 删除按钮操作 */
function handleDelete() {
  proxy.$modal
    .confirm('是否确认删除缺陷编号为"' + form.value.number + '"的数据项?')
    .then(() => {
      return delBug(form.value.id);
    })
    .then(() => {
      proxy.$modal.msgSuccess("删除成功");
      handleReturn();
    })
    .catch(() => {});
}

/** 添加/修改对象后触发事件 */
function afterSumbit() {
  getList();
  open.value = false;
}

/** 关闭添加/修改对话框前触发事件 */
function beforeClose() {
  open.value = false;
}
getInfo();
</script>
