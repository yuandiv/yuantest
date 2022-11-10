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
          <el-button type="warning" plain icon="Edit" @click="handleEdit" v-hasPermi="['pms:req:edit']">修改
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="warning" plain icon="Switch" @click="handleChange" v-hasPermi="['pms:req:addcase']">
            变更
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="success" plain icon="Connection" @click="handleAddCase" v-hasPermi="['pms:req:remove']">
            添加用例
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="danger" plain icon="SwitchButton" @click="handleClose" v-hasPermi="['pms:req:close']">关闭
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
          <el-card>
            <div class="card-header">
              <h4><strong>需求描述</strong></h4>
            </div>
            <div class="card-body">
              {{ form.desc }}
            </div>
            <el-divider />
            <div class="card-header">
              <h4><strong>验收标准</strong></h4>
            </div>
            <div class="card-body">
              {{ form.criteria }}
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
                  <el-descriptions-item label="需求名称">{{
                      form.name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="所属产品">{{
                      form.product_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="所属模块">{{
                      form.module_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="优先级">
                    <dict-tag :options="sys_priority_level" :value="form.priority" />
                  </el-descriptions-item>
                  <el-descriptions-item label="父需求">{{
                      form.parent_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="来源">{{
                      proxy.selectDictLabel(
                        pms_req_cfrom,
                        form.cfrom
                      )
                  }}</el-descriptions-item>
                  <el-descriptions-item label="类别">{{
                      proxy.selectDictLabel(pms_req_type, form.type)
                  }}</el-descriptions-item>
                  <el-descriptions-item label="负责人">{{
                      form.owner_name
                  }}</el-descriptions-item>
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
                  <el-descriptions-item label="关联版本">{{ form.versions }}
                  </el-descriptions-item>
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
              <span>1、需求描述</span>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>
    <!-- 添加或修改对话框 -->
    <add-req :id="id" v-model="open" :title="title" :operType="operType" :getMethod="getRequirement"
      :updateMethod="updateRequirement" @submited="submited" @close="open = false">
    </add-req>
  </div>
</template>
<script setup name="RequirementInfo">
import {
  getRequirement,
  updateRequirement,
  delRequirement,
} from "@/api/pms/requirement";
import AddReq from "./components/AddReq";

const { proxy } = getCurrentInstance();
const { sys_normal_disable, sys_priority_level, pms_req_cfrom, pms_req_type } =
  proxy.useDict(
    "sys_normal_disable",
    "sys_priority_level",
    "pms_req_cfrom",
    "pms_req_type"
  );

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

const id = ref(null);
const open = ref(false);
const title = ref("");
const operType = ref("update");
const loading = ref(false);
const activeName = ref("1");

/** 获取版本详情 */
function getInfo() {
  loading.value = true;
  const id = proxy.$route.params.id;
  getRequirement(id).then((response) => {
    form.value = response.data;
    loading.value = false;
  });
}

/** 返回操作 */
function handleReturn() {
  const obj = { path: "/pms/requirement" };
  proxy.$tab.closeOpenPage(obj);
}

/** 修改操作 */
function handleEdit() {
  id.value = form.value.id;
  open.value = true;
  title.value = "修改需求";
}

/** 变更操作 */
function handleChange(row) {
  id.value = row.id || ids.value;
  open.value = true;
  title.value = "变更需求";
  operType.value = "change";
}

/** 添加用例操作 */
function handleAddCase(row) {
  id.value = row.id || ids.value;
  open.value = true;
  title.value = "添加用例";
  operType.value = "addcase";
}

/** 关闭操作 */
function handleClose(row) {
  id.value = row.id || ids.value;
}

/** 删除按钮操作 */
function handleDelete() {
  proxy.$modal
    .confirm('是否确认删除版本编号为"' + form.value.id + '"的数据项?')
    .then(() => {
      return delVersion(form.value.id);
    })
    .then(() => {
      proxy.$modal.msgSuccess("删除成功");
      handleReturn();
    })
    .catch(() => { });
}

/** 添加/修改对象后触发事件 */
function submited() {
  getInfo();
}
getInfo();
</script>
