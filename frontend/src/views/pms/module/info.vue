<template>
  <div class="app-container">
    <!--对象操作-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Back" @click="handleBack"
          >返回</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="EditPen"
          @click="handleScript"
          v-hasPermi="['pms:mod:edit']"
          >脚本
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Edit"
          @click="handleEdit"
          v-hasPermi="['pms:mod:edit']"
          >修改</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          @click="handleDelete"
          v-hasPermi="['pms:mod:delete']"
          >删除
        </el-button>
      </el-col>
      <y-history-toolbar
        :prefix="form.prefix"
        :historys="historys"
        :command="handleCommand"
      />
    </el-row>

    <el-row :gutter="10">
      <!-- 左侧详情展示 -->
      <el-col :lg="16" :xs="24">
        <reqs-card :module="id" />
        <br />
        <cases-card :module="id" />
        <br />
        <bugs-card :module="id" />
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
                  <router-link
                    v-if="form.product"
                    :to="'/pms/product-info/index/' + form.product.value"
                    class="link-type"
                  >
                    <span>{{ form.product.label }}</span>
                  </router-link>
                </el-descriptions-item>
                <el-descriptions-item label="父模块">
                  <router-link
                    v-if="form.parent"
                    :to="'/pms/module-info/index/' + form.parent.value"
                    class="link-type"
                  >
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
                  <y-dict-tag
                    :options="sys_enable_disable"
                    :value="form.status"
                  />
                </el-descriptions-item>
                <el-descriptions-item label="标签">
                  <y-tag v-model="form.tags" :editable="false" />
                </el-descriptions-item>
              </el-descriptions>
            </el-tab-pane>
          </el-tabs>
        </el-card>
      </el-col>

      <!-- 添加或修改对话框 -->
      <au-mod
        :id="id"
        v-model="open"
        :title="title"
        :operate="operate"
        :getMethod="getModule"
        :updateMethod="updateModule"
        @submited="submited"
        @close="open = false"
      >
      </au-mod>

      <au-script
        :id="id"
        v-model="openScript"
        :title="title"
        :getMethod="getModule"
        :updateMethod="updateModule"
        @submited="submited"
        @close="openScript = false"
      >
      </au-script>
    </el-row>
  </div>
</template>

<script setup name="ModuleInfo">
import {
  getModule,
  getHistory,
  updateModule,
  delModule,
} from "@/api/pms/module";
import AuMod from "./components/AuMod";
import AuScript from "./components/AuScript";
import ReqsCard from "@/views/pms/requirement/components/ReqsCard";
import CasesCard from "@/views/tms/testcase/components/CasesCard";
import BugsCard from "@/views/tms/bug/components/BugsCard";

const { proxy } = getCurrentInstance();
const { sys_enable_disable } = proxy.useDict("sys_enable_disable");

const id = proxy.$route.params.id;
const open = ref(false);
const title = ref("");
const operate = ref("update");
const activeName = ref("1");
const historys = ref([]);
const openScript = ref(false);

const data = reactive({
  form: {},
});
const { form } = toRefs(data);

/** 获取模块详情 */
function getInfo() {
  Promise.all([getModule(id), getHistory(id)])
    .then(([moduleResponse, historyResponse]) => {
      form.value = moduleResponse.data;
      historys.value = historyResponse.data;
    })
    .catch((error) => {
      console.error("获取信息失败:", error);
    });
}

/** 查询某条历史记录 */
function handleCommand(command) {
  form.value = command;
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

/** 执行脚本 */
function handleScript() {
  openScript.value = true;
  title.value = "执行脚本";
}

/** 删除按钮操作 */
function handleDelete() {
  proxy.$modal
    .confirm(
      '是否确认删除模块"' +
        form.value.name +
        '"的数据项？若确认删除，该模块关联信息也将被删除！'
    )
    .then(() => {
      return delModule(id);
    })
    .then(() => {
      proxy.$modal.msgSuccess("删除成功");
      handleBack();
    })
    .catch(() => {});
}

/** 组件挂载完成事件 */
onMounted(() => {
  getInfo();
});

/** 添加/修改对象后触发事件 */
function submited() {
  getInfo();
}
</script>
