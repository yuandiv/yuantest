<template>
  <div class="app-container">
    <el-tabs v-model="activeName" class="demo-tabs" type="border-card" @tab-click="handleClick">
      <el-tab-pane v-for="(item,index) in tabs" :key="index" :label="item.label" :name="item.name" :closable="item.closable">
      <keep-alive>
        <component :is="item.content" @getList="getList"></component>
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
  components: { Requirement, Feature, Iterate, Version },
  data() {
    return {
      activeName: 'requirement', // 默认打开第一个
      tabs:[{
        label:'需求',
        name:'requirement', 
        content:Requirement, 
        closable:false, 
      },
      {
        label:'特性',
        name:'feature', 
        content:Feature, 
        closable:false, 
      },
      {
        label:'迭代',
        name:'iterate', 
        content:Iterate, 
        closable:false, 
      },
      {
        label:'版本',
        name:'version', 
        content:Version, 
        closable:false, 
      },
      {
        label:'概览',
        name:'summary', 
        content:Requirement, 
        closable:false, 
      },
      {
        label:'设置',
        name:'setting', 
        content:Requirement, 
        closable:false, 
      },
    ]

    }
  },
  methods: {
    handleClick(tab, event) {
      console.log(tab, event);
      console.log(this.$refs)
      // this.$refs[`${tab.paneName}Ref`].getList()
    }
  },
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