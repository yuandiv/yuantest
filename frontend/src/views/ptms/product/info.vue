<template>
  <div class="app-container">
    <el-tabs v-model="fristTab" class="demo-tabs" type="border-card" @tab-click="handleClick">
      <el-tab-pane v-for="(item,index) in tabs" :key="index" :label="item.label" :name="item.name">
        <keep-alive>
          <component :is="item.name" v-if="item.name == activeName"></component>
        </keep-alive>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>

<script>
  import Summary from "./components/Summary";
import Module from "./components/Module";
import Iterate from "./components/Iterate";
import Requirement from "./components/Requirement";
import Version from "./components/Version";
import Setting from "./components/Setting";

export default {
  name: "ProductInfo",
  components: {
    Summary,
    Requirement,
    Module,
    Iterate,
    Version,
    Setting,
  },
  data() {
    return {
      fristTab: 'summary', // 默认打开第一个
      activeName: 'summary',
      tabs: [{
        label: '概览',
        name: 'summary',
      },
      {
        label: '需求',
        name: 'requirement',
      },
      {
        label: '模块',
        name: 'module',
      },
      {
        label: '迭代',
        name: 'iterate',
      },
      {
        label: '版本',
        name: 'version',
      },
      {
        label: '设置',
        name: 'setting',
      },
      ]

    }
  },
  methods: {
    handleClick(tab, event) {
      this.activeName = tab.paneName
    }
  },
}
</script>

<style>
.demo-tabs>.el-tabs__comp {
  /* padding: 32px; */
  color: #6b778c;
  /* font-size: 32px; */
  /* font-weight: 600; */
}
</style>