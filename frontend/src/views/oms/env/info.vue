<template>
  <div>
    <div :loading="loading" class="app-container">
      <!--对象操作-->
      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="Back" @click="handleBack">
            返回
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="success"
            plain
            icon="Plus"
            @click="handleAddHost"
            v-hasPermi="['oms:env:addHost']"
            >添加主机
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="warning"
            plain
            icon="Edit"
            @click="handleEdit"
            v-hasPermi="['oms:env:edit']"
            >修改
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="danger"
            plain
            icon="Delete"
            @click="handleDelete"
            v-hasPermi="['oms:env:delete']"
            >删除
          </el-button>
        </el-col>
        <y-history-toolbar
          :prefix="form.prefix"
          :historys="historys"
          :command="handleCommand"
        />
      </el-row>

      <!-- 信息展示 -->
      <el-row :gutter="10">
        <!-- 左侧详情展示 -->
        <el-col :lg="16" :xs="24">
          <hosts-card :env="id" />
          <br />
          <el-card>
            <div class="card-header">
              <h4><strong>备注信息</strong></h4>
            </div>
            <div class="card-body">
              <div v-html="form.remark"></div>
            </div>
          </el-card>
        </el-col>

        <!-- 右侧属性展示 -->
        <el-col :lg="8" :xs="8">
          <el-card>
            <el-tabs v-model="activeName">
              <el-tab-pane label="基本信息" name="1">
                <el-descriptions direction="vertical" :column="1" border>
                  <el-descriptions-item label="环境名称">{{
                    form.name
                  }}</el-descriptions-item>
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
                </el-descriptions>
              </el-tab-pane>
            </el-tabs>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <!-- 添加或修改对话框 -->
    <au-env
      :id="id"
      v-model="open"
      :title="title"
      :operate="operate"
      :getMethod="getEnv"
      :updateMethod="updateEnv"
      @submited="submited"
      @close="open = false"
    >
    </au-env>
    <add-host
      :id="id"
      v-model="openAddHost"
      :title="title"
      :operate="operate"
      :getMethod="getEnv"
      :updateMethod="updateEnv"
      @submited="submited"
      @close="open = false"
    >
    </add-host>
  </div>
</template>

<script setup name="EnvInfo">
import { getEnv, getHistory, updateEnv, delEnv } from "@/api/oms/env";
import HostsCard from "@/views/oms/host/components/HostsCard";
import AuEnv from "./components/AuEnv";
import AddHost from "./components/AddHost";

const { proxy } = getCurrentInstance();
const { sys_enable_disable } = proxy.useDict("sys_enable_disable");

const id = ref(null);
const open = ref(false);
const title = ref("");
const loading = ref(false);
const operate = ref("update");
const activeName = ref("1");
const historys = ref([]);
const openAddHost = ref(false);

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

/** 获取环境详情 */
function getInfo() {
  loading.value = true;
  const id = proxy.$route.params.id;
  getEnv(id).then((response) => {
    form.value = response.data;
    loading.value = false;
  });
  getHistory(id).then((res) => {
    historys.value = res.data;
  });
}

/** 查询某条历史记录 */
function handleCommand(command) {
  form.value = command;
}

/** 节点单击事件 */
function handleNodeClick(data) {
  queryParams.value.host = data.id;
  handleQuery();
}

/** 返回按钮操作 */
function handleBack() {
  proxy.$router.back();
}

/** 添加用例按钮操作 */
function handleAddHost() {
  id.value = form.value.id;
  openAddHost.value = true;
  title.value = "添加主机";
}
/** 修改操作 */
function handleEdit() {
  id.value = form.value.id;
  open.value = true;
  title.value = "修改环境";
}

/** 删除按钮操作 */
function handleDelete() {
  proxy.$modal
    .confirm('是否确认删除环境编号为"' + form.value.number + '"的数据项?')
    .then(() => {
      return delEnv(form.value.id);
    })
    .then(() => {
      proxy.$modal.msgSuccess("删除成功");
      handleBack();
    })
    .catch(() => {});
}

/** 添加/修改对象后触发事件 */
function submited() {
  getInfo();
}
getInfo();
</script>
