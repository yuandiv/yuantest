<template>
  <div>
    <el-row :gutter="10" :loading="loading">
      <el-col :lg="16" :xs="24">
        <el-card>
          <div class="card-header">
            <h4><strong>需求描述</strong></h4>
          </div>
          <div class="card-body">
            {{ this.requirementData.desc }}
          </div>
          <el-divider />
          <div class="card-header">
            <h4><strong>验收标准</strong></h4>
          </div>
          <div class="card-body">
            {{ this.requirementData.criteria }}
          </div>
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
      <el-col :lg="8" :xs="8">
        <el-card>
          <el-tabs v-model="activeNameA">
            <el-tab-pane label="基本信息" name="first">
              <el-descriptions direction="vertical" :column="1" border>
                <el-descriptions-item label="所属产品">{{
                  this.requirementData.product
                }}</el-descriptions-item>
                <el-descriptions-item label="所属模块">{{
                  this.requirementData.module
                }}</el-descriptions-item>
                <el-descriptions-item label="需求来源"></el-descriptions-item>
                <el-descriptions-item label="状态">{{
                  this.requirementData.status
                }}</el-descriptions-item>
                <el-descriptions-item label="类别">{{
                  this.requirementData.type
                }}</el-descriptions-item>
                <el-descriptions-item label="优先级">{{
                  this.requirementData.priority
                }}</el-descriptions-item>
              </el-descriptions>
            </el-tab-pane>
            <el-tab-pane label="生命周期" name="second">
              <el-descriptions direction="vertical" :column="1" border>
                <el-descriptions-item label="创建"></el-descriptions-item>
                <el-descriptions-item label="指派"></el-descriptions-item>
                <el-descriptions-item label="评审"></el-descriptions-item>
                <el-descriptions-item label="关闭"></el-descriptions-item>
                <el-descriptions-item label="关闭原因"></el-descriptions-item>
                <el-descriptions-item label="最后修改"></el-descriptions-item>
              </el-descriptions>
            </el-tab-pane>
          </el-tabs>
        </el-card>
        <br />
        <el-card>
          <el-tabs v-model="activeNameB">
            <el-tab-pane label="相关信息" name="first">
              <el-descriptions direction="vertical" :column="1" border>
                <el-descriptions-item label="关联需求">{{
                  this.requirementData.requirements
                }}</el-descriptions-item>
                <el-descriptions-item label="关联用例">{{
                  this.requirementData.testcases
                }}</el-descriptions-item>
                <el-descriptions-item label="关联缺陷" :span="2">{{
                  this.requirementData.bugs
                }}</el-descriptions-item>
                <el-descriptions-item label="关联版本"
                  >{{ this.requirementData.versions }}
                </el-descriptions-item>
              </el-descriptions>
            </el-tab-pane>
          </el-tabs>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>
<script>
import { getRequirement } from "@/api/pms/requirement";
export default {
  name: "RequirementInfo",
  components: {},
  data() {
    return {
      form: {},
      loading: true,
      activeNameA: "first",
      activeNameB: "first",
      requirementData: {},
    };
  },
  methods: {
    /** 获取需求详情 */
    getInfo() {
      this.loading = true;
      const id = this.$route.params.id;
      getRequirement(id).then((response) => {
        this.requirementData = response.data;
        this.loading = false;
      });
    },
  },
  mounted() {
    this.getInfo();
  },
};
</script>