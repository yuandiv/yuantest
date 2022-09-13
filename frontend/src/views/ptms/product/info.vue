<template>
  <div class="app-container">
    <el-tabs v-model="activeName" class="demo-tabs" type="border-card" @tab-click="handleClick">
      <el-tab-pane label="需求" name="requirement" ref="requirementRef">
        <requirement></requirement>
      </el-tab-pane>
      <el-tab-pane label="特性" name="feature" ref="featureRef">
        <feature></feature>
      </el-tab-pane>
      <el-tab-pane label="迭代" name="iterate" ref="iterateRef">
        <iterate></iterate>
      </el-tab-pane>
      <el-tab-pane label="版本" name="version" ref="versionRef">
        <version></version>
      </el-tab-pane>
      <el-tab-pane label="概览" name="summary">概览</el-tab-pane>
      <el-tab-pane label="设置" name="setting">设置</el-tab-pane>
    </el-tabs>
  </div>
</template>

<script>
import Feature from "@/views/ptms/components/Feature";
import Iterate from "@/views/ptms/components/Iterate";
import Requirement from "@/views/ptms/components/Requirement";
import Version from "@/views/ptms/components/Version";
export default {
  name: "Product-Info",
  components: { Feature, Iterate, Requirement, Version },
  data() {
    return {
      activeName: 'requirement'
    }
  },
  methods: {
    handleClick(tab, event) {
      console.log(tab, event);
      // this.$refs[`${tab.paneName}Ref`].getList()
    }
  }
}
</script>

<style>
.demo-tabs>.el-tabs__content {
  /* padding: 32px; */
  color: #6b778c;
  /* font-size: 32px; */
  /* font-weight: 600; */
}
</style>