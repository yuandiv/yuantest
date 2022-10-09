<template>
  <div class="app-container">
    <!--对象操作-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleClose" v-hasPermi="['pms:requirement:add']">返回
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleUpdate"
          v-hasPermi="['pms:requirement:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleUpdate"
          v-hasPermi="['pms:requirement:edit']">变更</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Close" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['pms:requirement:remove']">指派</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['pms:requirement:remove']">添加用例</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['pms:requirement:remove']">关闭</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['pms:requirement:remove']">删除</el-button>
      </el-col>
    </el-row>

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
                this.requirementData.product_name
                }}</el-descriptions-item>
                <el-descriptions-item label="所属模块">{{
                this.requirementData.module_name
                }}</el-descriptions-item>
                <el-descriptions-item label="优先级">{{
                this.requirementData.priority
                }}</el-descriptions-item>
                <el-descriptions-item label="父需求">{{
                this.requirementData.parent
                }}</el-descriptions-item>
                <el-descriptions-item label="来源">{{
                this.requirementData.parent
                }}</el-descriptions-item>
                <el-descriptions-item label="状态">{{
                this.requirementData.status
                }}</el-descriptions-item>
                <el-descriptions-item label="类别">{{
                this.requirementData.type
                }}</el-descriptions-item>

              </el-descriptions>
            </el-tab-pane>
            <el-tab-pane label="生命周期" name="second">
              <el-descriptions direction="vertical" :column="1" border>
                <el-descriptions-item label="创建"></el-descriptions-item>
                <el-descriptions-item label="指派"></el-descriptions-item>
                <el-descriptions-item label="评审"></el-descriptions-item>
                <el-descriptions-item label="关闭"></el-descriptions-item>
                <el-descriptions-item label="修改"></el-descriptions-item>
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
                <el-descriptions-item label="关联版本">{{ this.requirementData.versions }}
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
    const dicts = this.useDict("sys_normal_disable", "sys_priority_level", "pms_req_cfrom", "pms_req_type");
    return {
      form: {},
      dicts: dicts,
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
    
    /** 返回按钮操作 */
    handleClose() {
      const obj = { path: "/pms/requirement" };
      this.$tab.closeOpenPage(obj);
    },
  },
  mounted() {
    this.getInfo();
  },
};
</script>