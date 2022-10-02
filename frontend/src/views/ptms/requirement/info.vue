<template>
  <div class="app-container">
    <el-tabs
      v-model="fristTab"
      class="demo-tabs"
      type="border-card"
      @tab-click="handleClick"
    >
      <el-tab-pane
        v-for="(item, index) in tabs"
        :key="index"
        :label="item.label"
        :name="item.name"
      >
        <keep-alive>
          <component
            :is="item.name"
            :form="form"
            :rules="rules"
            :dicts="dicts"
            v-loading="loading"
            :visibles="visibles"
            :ownerList="ownerList"
            :parentList="parentList"
            ref="requirementRef"
            @submitForm="submitForm"
            v-if="item.name == activeName"
          ></component>
        </keep-alive>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>
  
  <script>
import {
  listRequirement,
  getRequirement,
  updateRequirement,
} from "@/api/ptms/requirement";
import { listUser } from "@/api/system/user";
import BaseInfo from "../components/BaseInfo";
import RelatedInfo from "../components/RelatedInfo";

export default {
  name: "RequirementInfo",
  components: {
    BaseInfo,
    RelatedInfo,
  },
  data() {
    const dicts = this.useDict("sys_normal_disable", "sys_priority_level");
    const visibles = ref({
      name: true,
      owner: true,
      priority: true,
      parent: true,
      desc: true,
      remark: true,
    });
    const rules = ref({
      name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
      owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
      priority: [
        { required: true, message: "优先级不能为空", trigger: "blur" },
      ],
      desc: [{ required: true, message: "优先级不能为空", trigger: "blur" }],
    });
    return {
      form: {},
      rules: rules,
      dicts: dicts,
      loading: true,
      visibles: visibles,
      ownerList: [],
      parentList: [],
      fristTab: "baseInfo", // 默认打开第一个
      activeName: "baseInfo",
      tabs: [
        {
          label: "基础信息",
          name: "baseInfo",
        },
        {
          label: "关联信息",
          name: "relatedInfo",
        },
      ],
    };
  },
  methods: {
    /** tab切换事件 */
    handleClick(tab, event) {
      this.activeName = tab.paneName;
    },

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
  
  <style>
.demo-tabs > .el-tabs__comp {
  /* padding: 32px; */
  color: #6b778c;
  /* font-size: 32px; */
  /* font-weight: 600; */
}
</style>