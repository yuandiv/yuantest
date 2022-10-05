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
          <component :is="item.name" v-if="item.name == activeName"></component>
        </keep-alive>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>
  
  <script>
import RequirementBaseInfo from "./components/RequirementBaseInfo";
import RelatedInfo from "../components/RelatedInfo";

export default {
  name: "RequirementInfo",
  components: {
    RequirementBaseInfo,
    RelatedInfo,
  },
  data() {
    const dicts = this.useDict("sys_normal_disable", "sys_priority_level");
    return {
      dicts: dicts,
      fristTab: "requirementBaseInfo",
      activeName: "requirementBaseInfo",
      tabs: [
        {
          label: "基础信息",
          name: "requirementBaseInfo",
        },
        {
          label: "统计信息",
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
  },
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