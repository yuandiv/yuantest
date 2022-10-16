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
        <el-button type="warning" plain icon="Edit" @click="handleEdit" v-hasPermi="['pms:req:edit']">修改
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Switch" @click="handleChange" v-hasPermi="['pms:req:addcase']">
          变更
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Pointer" @click="handleAssign" v-hasPermi="['pms:req:assign']">指派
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
        <el-tabs v-model="fristTab" class="demo-tabs" type="border-card" @tab-click="handleClick">
          <el-tab-pane v-for="(item, index) in tabs" :key="index" :label="item.label" :name="item.name">
            <keep-alive>
              <component :is="item.name" v-if="item.name == activeName"></component>
            </keep-alive>
          </el-tab-pane>
        </el-tabs>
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
                <el-descriptions-item label="版本名称">{{
                this.form.name
                }}</el-descriptions-item>
                <el-descriptions-item label="所属产品">{{
                this.form.product_name
                }}</el-descriptions-item>
                <el-descriptions-item label="父版本">{{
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
                <el-descriptions-item label="关联版本">{{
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
            <span>1、版本描述</span>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 添加或修改对话框 -->
    <add-req :id="id" :open="open" :title="title" :operType="operType" @afterSumbit="afterSumbit"
      @beforeClose="beforeClose">
    </add-req>
  </div>
</template>
<script>
import { getVersion, delVersion } from "@/api/pms/version";
import AddReq from "../components/AddReq";

export default {
  name: "VersionInfo",
  components: { AddReq },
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
      loading: false,
      fristTab: "summary", // 默认打开第一个
      activeName: "summary",
      tabs: [
        {
          label: "完成的需求",
          name: "summary",
        },
        {
          label: "解决的BUG",
          name: "setting",
        },
        {
          label: "产生的BUG",
          name: "setting",
        },
        {
          label: "版本详情",
          name: "setting",
        },
      ],
    };
  },
  methods: {

     handleClick(tab, event) {
      this.activeName = tab.paneName;
    },

    /** 获取版本详情 */
    getInfo() {
      this.loading = true;
      const id = this.$route.params.id;
      getVersion(id).then((response) => {
        this.form = response.data;
        this.loading = false;
      });
    },

    /** 返回操作 */
    handleReturn() {
      const obj = { path: "/pms/version" };
      this.$tab.closeOpenPage(obj);
    },

    /** 修改操作 */
    handleEdit() {
      this.id = this.form.id
      this.open = true;
      this.title = "修改版本";
    },

    /** 变更操作 */
    handleChange() {
      this.id = this.form.id
      this.open = true;
      this.title = "变更版本";
      this.operType = 'change'
    },

    /** 指派操作 */
    handleAssign() {
      this.id = this.form.id
      this.open = true;
      this.title = "指派版本给";
      this.operType = 'assign'
    },

    /** 添加用例操作 */
    handleAddCase() {
      this.id = this.form.id
      this.open = true;
      this.title = "添加用例";
      this.operType = 'addcase'
    },

    /** 关闭操作 */
    handleClose() {
      this.id = this.form.id
    },

    /** 删除按钮操作 */
    handleDelete() {
      this.$modal
        .confirm('是否确认删除版本编号为"' + this.form.id + '"的数据项?')
        .then(() => {
          return delVersion(this.form.id);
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