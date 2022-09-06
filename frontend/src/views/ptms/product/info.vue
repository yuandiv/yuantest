<template>
  <div class="app-container">
    <el-tabs
      :tab-position="tabPosition"
      v-model="activeName"
      class="demo-tabs"
      type="border-card"
      @tab-click="handleClick"
    >
      <el-tab-pane label="概览" name="summary">概览</el-tab-pane>
      <el-tab-pane label="需求" name="requirement">
        <requirement></requirement>
      </el-tab-pane>
      <el-tab-pane label="特性" name="feature">
        <feature></feature>
      </el-tab-pane>
      <el-tab-pane label="迭代" name="iterate">
        <iterate></iterate>
      </el-tab-pane>
      <el-tab-pane label="版本" name="version">
        <version></version>  
      </el-tab-pane>
      <el-tab-pane label="缺陷" name="bug">缺陷</el-tab-pane>
      <el-tab-pane label="任务" name="job">任务</el-tab-pane>
      <el-tab-pane label="设置" name="setting">设置</el-tab-pane>
    </el-tabs>
  </div>
</template>

<script setup name="Product">
import Feature from '@/views/ptms/components/Feature'
import Iterate from '@/views/ptms/components/Iterate'
import Requirement from '@/views/ptms/components/Requirement'
import Version from '@/views/ptms/components/Version'
</script>

<style>
.demo-tabs > .el-tabs__content {
  /* padding: 32px; */
  color: #6b778c;
  /* font-size: 32px; */
  /* font-weight: 600; */
}
</style>