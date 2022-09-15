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
import Feature from "@/views/ptms/components/Feature";
import Iterate from "@/views/ptms/components/Iterate";
import Requirement from "@/views/ptms/components/Requirement";
import Version from "@/views/ptms/components/Version";


export default {
  name: "ProductInfo",
  components: {
    Requirement,
    Feature,
    Iterate,
    Version,
  },
  data() {
    return {
      fristTab: 'requirement', // 默认打开第一个
      activeName: 'requirement',
      tabs: [{
        label: '需求',
        name: 'requirement',
      },
      {
        label: '特性',
        name: 'feature',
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
        label: '概览',
        name: 'summary',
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