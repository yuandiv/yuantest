<template>
  <div class="app-container">

    <!--对象操作-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Close" @click="handleReturn">
          返回
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" @click="handleEdit" v-hasPermi="['pms:mod:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" @click="handleDelete" v-hasPermi="['pms:mod:remove']">删除
        </el-button>
      </el-col>
    </el-row>

    <el-row :gutter="10" :loading="loading">

      <!-- 左侧详情展示 -->
      <el-col :lg="16" :xs="24">
        <req-card></req-card>
        <br />
        <el-card>
          <div class="card-header">
            <h4><strong>模块描述</strong></h4>
          </div>
          <div class="card-body">
            {{ this.form.desc }}
          </div>
        </el-card>
        <br />
        <el-card>
          <div class="card-header">
            <h4><strong>备注信息</strong></h4>
          </div>
          <div class="card-body">
            {{ this.form.remark }}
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
                this.form.name
                }}</el-descriptions-item>
                <el-descriptions-item label="所属产品">{{
                this.form.product_name
                }}</el-descriptions-item>
                <el-descriptions-item label="父模块">{{
                this.form.parent_name
                }}</el-descriptions-item>
                <el-descriptions-item label="负责人">{{
                this.form.owner_name
                }}</el-descriptions-item>
                <el-descriptions-item label="创建人">{{
                this.form.creator_name
                }}</el-descriptions-item>
                <el-descriptions-item label="创建时间">{{
                this.form.create_time
                }}</el-descriptions-item>
                <el-descriptions-item label="状态">{{
                this.selectDictLabel(
                dicts["sys_normal_disable"],
                this.form.status
                )
                }}</el-descriptions-item>
              </el-descriptions>
            </el-tab-pane>
            <el-tab-pane label="相关信息" name="2">
              <el-descriptions direction="vertical" :column="1" border>
                <el-descriptions-item label="关联模块">{{
                this.form.requirements
                }}</el-descriptions-item>
                <el-descriptions-item label="关联用例">{{
                this.form.testcases
                }}</el-descriptions-item>
                <el-descriptions-item label="关联缺陷" :span="2">{{
                this.form.bugs
                }}</el-descriptions-item>
                <el-descriptions-item label="关联版本">{{ this.form.versions }}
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
            <span>1、模块描述</span>
          </div>
        </el-card>
      </el-col>

      <!-- 添加或修改对话框 -->
      <add-item :id="id" :open="open" :title="title" :operType="operType" @afterSumbit="afterSumbit"
        @beforeClose="beforeClose">
      </add-item>
    </el-row>
  </div>
</template>

<script>
import { getModule, delModule } from "@/api/pms/module";
import ReqCard from "../requirement/components/ReqCard";
import AddItem from "@/views/components/AddItem";

export default {
  name: "ModuleInfo",
  components: { AddItem, ReqCard },
  data() {
    const dicts = this.useDict(
      "sys_normal_disable",
      "sys_priority_level",
      "pms_req_cfrom",
      "pms_req_type"
    );
    return {
      id: undefined,
      open: false,
      title: "",
      form: {},
      dicts: dicts,
      operType: "update",
      loading: true,
      activeName: "1",
    };
  },
  methods: {
    /** 获取模块详情 */
    getInfo() {
      this.loading = true;
      const id = this.$route.params.id;
      getModule(id).then((response) => {
        this.form = response.data;
        this.loading = false;
      });
    },

    /**Card更多事件 */
    handleMoreSelect() {
      console.log("handleMore");
    },

    /** 返回按钮操作 */
    handleReturn() {
      const obj = { path: "/pms/module" };
      this.$tab.closeOpenPage(obj);
    },

    /** 修改按钮操作 */
    handleEdit() {
      this.id = this.form.id
      this.open = true;
      this.title = "修改模块";
    },

    /** 删除按钮操作 */
    handleDelete() {
      this.$modal
        .confirm('是否确认删除模块编号为"' + ids + '"的数据项? 若确认删除，该模块关联信息也将被删除！')
        .then(() => {
          return delModule(this.form.id);
        })
        .then(() => {
          this.$modal.msgSuccess("删除成功");
          this.handleReturn()
        })
        .catch(() => { });
    },

    /** 添加/修改对象后触发事件 */
    afterSumbit() {
      this.getInfo();
      this.open = false;
    },

    /** 关闭添加/修改对话框前触发事件 */
    beforeClose() {
      this.open = false;
    },
  },
  mounted() {
    this.getInfo();
  },
};
</script>
