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
import Summary from "./components/Summary";
import Testcase from "./components/Testcase";
import Setting from "./components/Setting";

export default {
  name: "ProductInfo",
  components: {
    Summary,
    Testcase,
    Setting,
  },
  data() {
    return {
      fristTab: "summary", // 默认打开第一个
      activeName: "summary",
      tabs: [
        {
          label: "概览",
          name: "summary",
        },
        {
          label: "用例",
          name: "testcase",
        },
        {
          label: "设置",
          name: "setting",
        },
      ],
    };
  },
  methods: {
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
