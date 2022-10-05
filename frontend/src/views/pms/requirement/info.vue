<template>
  <div class="app-container">
    <el-row :gutter="10">
      <el-col :lg="16" :xs="24">
        <el-card>
          <div class="card-header">
            <h3><strong>需求描述</strong></h3>
            <!-- <el-button class="button" text>Operation button</el-button> -->
          </div>
          <div class="card-body">
            <span>1、需求描述</span>
          </div>
          <el-divider />
          <div class="card-header">
            <h3><strong>验收标准</strong></h3>
            <!-- <el-button class="button" text>Operation button</el-button> -->
          </div>
          <div class="card-body">
            <span>1、需求描述</span>
          </div>
        </el-card>
        <br />
        <el-card>
          <div class="card-header">
            <h3><strong>历史记录</strong></h3>
            <!-- <el-button class="button" text>Operation button</el-button> -->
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
                <el-descriptions-item label="所属产品"></el-descriptions-item>
                <el-descriptions-item label="所属模块"></el-descriptions-item>
                <el-descriptions-item label="需求来源"></el-descriptions-item>
                <el-descriptions-item label="状态"></el-descriptions-item>
                <el-descriptions-item label="类别"></el-descriptions-item>
                <el-descriptions-item label="优先级"></el-descriptions-item>
              </el-descriptions>
            </el-tab-pane>
            <el-tab-pane label="生命周期" name="second">
              <el-descriptions direction="vertical" :column="1" border>
                <el-descriptions-item label="创建"></el-descriptions-item>
                <el-descriptions-item label="指派"></el-descriptions-item>
                <el-descriptions-item label="评审"></el-descriptions-item>
                <el-descriptions-item label="关闭"></el-descriptions-item>
                <el-descriptions-item label="关闭原因"></el-descriptions-item>
                <el-descriptions-item label="最后修改"
                  >啊啊</el-descriptions-item
                >
              </el-descriptions>
            </el-tab-pane>
          </el-tabs>
        </el-card>
        <br />
        <el-card>
          <el-tabs v-model="activeNameB">
            <el-tab-pane label="相关信息" name="first">
              <el-descriptions direction="vertical" :column="1" border>
                <el-descriptions-item label="关联需求"
                  >No.1188, Wuzhong Avenue, Wuzhong District, Suzhou, Jiangsu
                  Province
                </el-descriptions-item>
                <el-descriptions-item label="关联用例"
                  >18100000000</el-descriptions-item
                >
                <el-descriptions-item label="关联缺陷" :span="2"
                  >Suzhou</el-descriptions-item
                >
                <el-descriptions-item label="关联版本">
                  <el-tag size="small">School</el-tag>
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
import {
  listRequirement,
  getRequirement,
  updateRequirement,
} from "@/api/pms/requirement";
import { listUser } from "@/api/system/user";
export default {
    name: "RequirementInfo",
    components:{},
    data(){
        return{
            form:{},
            loading: true,
            activeNameA:"first",
            activeNameB:"first"
        }
    },
    methods: {

    /** 获取负责人列表 */
    getOwnerList() {
      listUser().then((response) => {
        this.ownerList = response.data.rows;
      });
    },

    /** 获取需求列表 */
    getParentList() {
      listRequirement().then((response) => {
        this.parentList = response.data.rows;
      });
    },

    /** 提交按钮 */
    submitForm() {
      updateRequirement(this.form).then((response) => {
        this.$modal.msgSuccess("修改成功");
      });
    },

    /** 获取需求详情 */
    getRequirementInfo() {
      this.loading = true;
      const id = this.$route.params.id;
      getRequirement(id).then((response) => {
        this.form = response.data;
        this.getOwnerList();
        this.getParentList();
        this.loading = false;
      });
    },
  },
  mounted(){
    this.getRequirementInfo();
  }
};
</script>