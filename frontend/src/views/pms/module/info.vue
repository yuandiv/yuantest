<template>
  <div class="app-container">
    <!--对象操作-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Back" @click="handleBack">返回</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" @click="handleEdit" v-hasPermi="['pms:mod:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" @click="handleDelete" v-hasPermi="['pms:mod:delete']">删除
        </el-button>
      </el-col>
      <div class="top-right-btn">
        <el-row>
          <el-tooltip class="item" effect="dark" content="版本" placement="top">
            <el-dropdown @command="handleCommand" class="el-button" max-height="300px" trigger="click">
              <span>
                #{{ form.prefix }}<el-icon><arrow-down /></el-icon>
              </span>
              <template #dropdown>
                <el-dropdown-menu>
                  <el-dropdown-item :command="history" v-for="(history, index) in historys">#{{ index
                  }}</el-dropdown-item>
                </el-dropdown-menu>
              </template>
            </el-dropdown>
          </el-tooltip>
        </el-row>
      </div>
    </el-row>

    <el-row :gutter="10" :loading="loading">
      <!-- 左侧详情展示 -->
      <el-col :lg="16" :xs="24">
        <req-card :module="id" />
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
                <el-descriptions-item label="模块名称">{{
                  form.name
                }}</el-descriptions-item>
                <el-descriptions-item label="所属产品">
                  <router-link v-if="form.product" :to="'/pms/product-info/index/' + form.product.value"
                    class="link-type">
                    <span>{{ form.product.label }}</span>
                  </router-link>
                </el-descriptions-item>
                <el-descriptions-item label="父模块">
                  <router-link v-if="form.parent" :to="'/pms/product-info/index/' + form.parent.value" class="link-type">
                    <span>{{ form.parent.label }}</span>
                  </router-link>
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
                <el-descriptions-item label="关联模块">{{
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
      </el-col>

      <!-- 添加或修改对话框 -->
      <au-mod :id="id" v-model="open" :title="title" :operType="operType" :getMethod="getModule"
        :updateMethod="updateModule" @submited="submited" @close="open = false">
      </au-mod>
    </el-row>
  </div>
</template>

<script setup name="ModuleInfo">
import { getModule, getHistory, updateModule, delModule } from "@/api/pms/module";
import ReqCard from "@/views/tms/requirement/components/ReqCard";
import AuMod from "./components/AuMod";

const { proxy } = getCurrentInstance();
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");

const id = proxy.$route.params.id;
const open = ref(false);
const title = ref("");
const operType = ref("update");
const loading = ref(true);
const activeName = ref("1");
const historys = ref([]);

const data = reactive({
  form: {},
});
const { form } = toRefs(data);

/** 获取模块详情 */
function getInfo() {
  loading.value = true;
  getModule(id).then((res) => {
    form.value = res.data;
    loading.value = false;
  });
  getHistory({ id: id }).then((res) => {
    historys.value = res.data
  });
}

function handleCommand(command) {
  form.value = command
}

/** 返回按钮操作 */
function handleBack() {
  proxy.$router.back();
}

/** 修改按钮操作 */
function handleEdit() {
  open.value = true;
  title.value = "修改模块";
}

/** 删除按钮操作 */
function handleDelete() {
  proxy.$modal
    .confirm(
      '是否确认删除模块"' + form.value.name + '"的数据项？若确认删除，该模块关联信息也将被删除！'
    )
    .then(() => {
      return delModule(id);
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
