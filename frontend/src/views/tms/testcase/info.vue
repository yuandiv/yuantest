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
              <h4><strong>组网环境</strong></h4>
            </div>
            <div class="card-body">
              {{ this.form.net }}
            </div>
            <el-divider />
            <div class="card-header">
              <h4><strong>自动化参数</strong></h4>
            </div>
            <div class="card-body">
              {{ this.form.autoparams }}
            </div>
            <el-divider />
            <div class="card-header">
              <h4><strong>操作步骤</strong></h4>
            </div>
            <div class="card-body">
              {{ this.form.steps }}
            </div>
            <el-divider />
            <div class="card-header">
              <h4><strong>期望结果</strong></h4>
            </div>
            <div class="card-body">
              {{ this.form.expect }}
            </div>
          </el-card>
          <br />
          <el-card>
            <div class="card-header">
              <h4><strong>用例描述</strong></h4>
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
                  <el-descriptions-item label="用例编号">{{
                    this.form.number
                  }}</el-descriptions-item>
                  <el-descriptions-item label="用例名称">{{
                    this.form.name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="所属产品">{{
                    this.form.product_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="所属版本">{{
                    this.form.version_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="所属模块">{{
                    this.form.module_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="用例类型">{{
                    this.selectDictLabel(dicts["tms_tc_type"], this.form.type)
                  }}</el-descriptions-item>
                  <el-descriptions-item label="用例级别">{{
                    this.selectDictLabel(
                      dicts["sys_priority_level"],
                      this.form.level
                    )
                  }}</el-descriptions-item>
                  <el-descriptions-item label="适用阶段">{{
                    this.selectDictLabel(dicts["tms_tc_stage"], this.form.stage)
                  }}</el-descriptions-item>
                  <el-descriptions-item label="是否可自动化">{{
                    this.selectDictLabel(dicts["sys_yes_no"], this.form.isauto)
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
                  <el-descriptions-item label="关联需求">{{
                    this.form.reqs
                  }}</el-descriptions-item>
                  <el-descriptions-item label="关联用例">{{
                    this.form.tcs
                  }}</el-descriptions-item>
                  <el-descriptions-item label="关联缺陷" :span="2">{{
                    this.form.bugs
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
    <add-item
      :id="id"
      :open="open"
      type="testcase"
      :title="title"
      :operType="operType"
      @afterSumbit="afterSumbit"
      @beforeClose="beforeClose"
    >
    </add-item>
  </div>
</template>
<script>
import { getTestCase, delTestCase } from "@/api/tms/testcase";
import AddItem from "@/views/components/AddItem";

export default {
  name: "TestCaseInfo",
  components: { AddItem },
  data() {
    const dicts = this.useDict(
      "tms_tc_type",
      "tms_tc_stage",
      "sys_yes_no",
      "sys_priority_level",
      "sys_normal_disable"
    );
    return {
      id: null,
      form: {},
      open: false,
      title: "",
      dicts: dicts,
      operType: "update",
      loading: false,
      activeName: "1",
    };
  },
  methods: {
    /** 获取用例详情 */
    getInfo() {
      this.loading = true;
      const id = this.$route.params.id;
      getTestCase(id).then((response) => {
        this.form = response.data;
        this.loading = false;
      });
    },

    /** 返回操作 */
    handleReturn() {
      const obj = { path: "/tms/testcase" };
      this.$tab.closeOpenPage(obj);
    },

    /** 修改操作 */
    handleEdit() {
      this.id = this.form.id;
      this.open = true;
      this.title = "修改用例";
    },

    /** 关闭操作 */
    handleClose() {
      this.id = this.form.id;
    },

    /** 删除按钮操作 */
    handleDelete() {
      this.$modal
        .confirm('是否确认删除用例编号为"' + this.form.id + '"的数据项?')
        .then(() => {
          return delTestCase(this.form.id);
        })
        .then(() => {
          this.$modal.msgSuccess("删除成功");
          this.handleReturn();
        })
        .catch(() => {});
    },

    /** 添加/修改对象后触发事件 */
    afterSumbit() {
      this.getInfo();
      this.open = false;
    },
  },
  mounted() {
    this.getInfo();
  },
};
</script>