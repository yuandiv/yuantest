<template>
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
        <req-card></req-card>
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
                <el-descriptions-item label="版本名称">{{
                  form.name
                }}</el-descriptions-item>
                <el-descriptions-item label="所属产品">{{
                  form.product_name
                }}</el-descriptions-item>
                <el-descriptions-item label="父版本">{{
                  form.parent_name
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
                <el-descriptions-item label="状态">{{
                  proxy.selectDictLabel(sys_normal_disable, form.status)
                }}</el-descriptions-item>
              </el-descriptions>
            </el-tab-pane>
            <el-tab-pane label="相关信息" name="2">
              <el-descriptions direction="vertical" :column="1" border>
                <el-descriptions-item label="关联版本">{{
                  form.reqs
                }}</el-descriptions-item>
                <el-descriptions-item label="关联用例">{{
                  form.tcs
                }}</el-descriptions-item>
                <el-descriptions-item label="关联缺陷" :span="2">{{
                  form.bugs
                }}</el-descriptions-item>
                <el-descriptions-item label="关联版本"
                  >{{ form.versions }}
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
            <span>1、版本描述</span>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 添加或修改对话框 -->
    <add-ver
      :id="id"
      :open="open"
      :title="title"
      :operType="operType"
      @afterSumbit="afterSumbit"
      @beforeClose="beforeClose"
    >
    </add-ver>
  </div>
</template>
<script setup name="VersionInfo">
import { getVersion, delVersion } from "@/api/pms/version";
import ReqCard from "@/views/pms/requirement/components/ReqCard";
import AddVer from "./components/AddVer";

const { proxy } = getCurrentInstance();
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");

const data = reactive({
  form: {},
  queryParams: {
    nopaginate: true,
    product: undefined,
    version: undefined,
    module: undefined,
    name: undefined,
  },
  rules: {
    product: [{ required: true, message: "产品名称不能为空", trigger: "blur" }],
    name: [{ required: true, message: "版本名称不能为空", trigger: "blur" }],
  },
});

const { queryParams, form, rules } = toRefs(data);

const id = ref(null);
const open = ref(false);
const title = ref("");
const operType = ref("update");
const loading = ref(false);
const activeName = ref("1");

function handleClick(tab, event) {
  activeName.value = tab.paneName;
}

/** 获取版本详情 */
function getInfo() {
  loading.value = true;
  const id = proxy.$route.params.id;
  getVersion(id).then((response) => {
    form.value = response.data;
    loading.value = false;
  });
}

/** 返回操作 */
function handleReturn() {
  const obj = { path: "/pms/version" };
  proxy.$tab.closeOpenPage(obj);
}

/** 修改操作 */
function handleEdit() {
  id.value = form.id;
  open.value = true;
  title.value = "修改版本";
}

/** 删除按钮操作 */
function handleDelete() {
  proxy.$modal
    .confirm('是否确认删除版本编号为"' + form.id + '"的数据项?')
    .then(() => {
      return delVersion(form.id);
    })
    .then(() => {
      proxy.$modal.msgSuccess("删除成功");
      handleReturn();
    })
    .catch(() => {});
}

/** 添加/修改对象后触发事件 */
function afterSumbit() {
  getInfo();
  open.vlaue = false;
}

/** 关闭添加/修改对话框前触发事件 */
function beforeClose() {
  open.vlaue = false;
}
getInfo();
</script>
