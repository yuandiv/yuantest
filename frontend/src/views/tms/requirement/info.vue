<template>
  <div>
    <div :loading="loading" class="app-container">
      <!--对象操作-->
      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="Back" @click="handleBack">返回</el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button :disabled="form.status != '4'" type="primary" plain icon="MagicStick" @click="handleActive"
            v-hasPermi="['pms:req:active']">
            激活
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="primary" plain icon="Connection" @click="handleAddCase" v-hasPermi="['pms:req:addcase']">
            关联用例
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="primary" plain icon="Edit" @click="handleEdit" v-hasPermi="['pms:req:edit']">修改
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button :disabled="form.status != '2'" type="primary" plain icon="Switch" @click="handleChange"
            v-hasPermi="['pms:req:change']">
            变更
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button :disabled="form.status == '4'" type="primary" plain icon="SwitchButton" @click="handleClose"
            v-hasPermi="['pms:req:close']">关闭
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button type="primary" plain icon="Delete" @click="handleDelete" v-hasPermi="['pms:req:delete']">删除
          </el-button>
        </el-col>
        <history-toolbar :prefix="form.prefix" :historys="historys" :command="handleCommand" />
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
                  <el-descriptions-item label="需求编号">{{
                    form.id
                  }}</el-descriptions-item>
                  <el-descriptions-item label="所属产品">
                    <router-link v-if="form.product" :to="'/pms/product-info/index/' + form.product.value"
                      class="link-type">
                      <span>{{ form.product.label }}</span>
                    </router-link>
                  </el-descriptions-item>
                  <el-descriptions-item label="所属模块">
                    <router-link v-if="form.module" :to="'/pms/module-info/index/' + form.module.value" class="link-type">
                      <span>{{ form.module.label }}</span>
                    </router-link>
                  </el-descriptions-item>
                  <el-descriptions-item label="优先级">
                    <dict-tag :options="sys_priority_level" :value="form.priority" />
                  </el-descriptions-item>
                  <el-descriptions-item label="父需求">{{
                    form.parent
                  }}</el-descriptions-item>
                  <el-descriptions-item label="来源">
                    <dict-tag :options="pms_req_cfrom" :value="form.come_from" />
                  </el-descriptions-item>
                  <el-descriptions-item label="类别">
                    <dict-tag :options="pms_req_type" :value="form.type" />
                  </el-descriptions-item>
                  <el-descriptions-item label="负责人">{{
                    form.owner
                  }}</el-descriptions-item>
                  <el-descriptions-item label="创建人">{{
                    form.creator_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="创建时间">{{
                    form.create_time
                  }}</el-descriptions-item>
                  <el-descriptions-item label="状态">
                    <dict-tag :options="pms_req_status" :value="form.status" />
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
              <h4><strong>操作记录</strong></h4>
            </div>
            <div class="card-body">
              <el-collapse>
                <el-collapse-item v-for="record in form.history" :title=record.title>
                  <li v-for="sub in record.content">
                    {{ sub }}
                  </li>
                </el-collapse-item>
              </el-collapse>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <!-- 添加或修改对话框 -->
    <au-req :id="id" v-model="openAuReq" :title="title" :operType="operType" :getMethod="getRequirement"
      :updateMethod="updateRequirement" @submited="getInfo" @close="openAuReq = false">
    </au-req>

    <!-- 关闭需求对话框 -->
    <req-close :id="id" v-model="openClReq" :title="title" :getMethod="getRequirement" :updateMethod="updateRequirement"
      @submited="getInfo" @close="openClReq = false">
    </req-close>

    <!-- 添加用例对话框 -->
    <ad-case :id="id" v-model="openAdCase" :title="title" :getMethod="getRequirement" :updateMethod="updateRequirement"
      @submited="getInfo" @close="openAdCase = false">
    </ad-case>
  </div>
</template>
<script setup name="ReqInfo">
import {
  getRequirement,
  getHistory,
  updateRequirement,
  delRequirement,
} from "@/api/tms/requirement";
import AuReq from "./components/AuReq";
import AdCase from "./components/AdCase";
import ReqClose from "./components/ReqClose";

const { proxy } = getCurrentInstance();
const { pms_req_status, sys_priority_level, pms_req_cfrom, pms_req_type } =
  proxy.useDict(
    "pms_req_status",
    "sys_priority_level",
    "pms_req_cfrom",
    "pms_req_type"
  );

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

const id = proxy.$route.params.id;
const title = ref("");
const operType = ref("update");
const loading = ref(false);
const activeName = ref("1");
const openAuReq = ref(false);
const openAdCase = ref(false);
const openClReq = ref(false);
const historys = ref([]);

/** 获取版本详情 */
function getInfo() {
  loading.value = true;
  getRequirement(id).then((response) => {
    form.value = response.data;
    loading.value = false;
  });
  getHistory(id).then((res) => {
    historys.value = res.data
  });
}

/** 查询某条历史记录 */
function handleCommand(command) {
  form.value = command
}

/** 返回按钮操作 */
function handleBack() {
  proxy.$router.back();
}

function handleActive() {
  form.value.status = '2' // 将需求状态重置为 “激活”
  updateRequirement(form.value).then((res) => {
    proxy.$modal.msgSuccess("激活成功");
    getInfo()
  });
}

/** 关联用例操作 */
function handleAddCase() {
  openAdCase.value = true;
  title.value = "关联用例";
}

/** 修改操作 */
function handleEdit() {
  openAuReq.value = true;
  title.value = "修改需求";
}

/** 变更操作 */
function handleChange() {
  openAuReq.value = true;
  title.value = "变更需求";
  operType.value = 'change'
}

/** 关闭操作 */
function handleClose() {
  openClReq.value = true;
  title.value = "关闭需求";
}

/** 删除按钮操作 */
function handleDelete() {
  proxy.$modal
    .confirm('是否确认删除需求"' + form.value.name + '"的数据项？若确认删除，该需求关联信息也将被删除！')
    .then(() => {
      return delRequirement(id);
    })
    .then(() => {
      proxy.$modal.msgSuccess("删除成功");
      handleBack();
    })
    .catch(() => { });
}

/** 添加/修改对象后触发事件 */
// function submited() {
//   getInfo();
// }
getInfo();
</script>
