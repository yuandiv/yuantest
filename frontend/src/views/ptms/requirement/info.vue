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
          <component :is="item.name" v-if="item.name == activeName" :visibles="visibles"></component>
        </keep-alive>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>
  
  <script>
import BaseInfo from "../components/BaseInfo";
import ExtendInfo from "../components/ExtendInfo";
import RelatedInfo from "../components/RelatedInfo";
import AttachmentInfo from "../components/AttachmentInfo";

export default {
  name: "ProductInfo",
  components: {
    BaseInfo,
    ExtendInfo,
    RelatedInfo,
    AttachmentInfo,
  },
  data() {
    const visibles = ref({
      name: true,
      owner: true,
      priority: true,
      parent: true,
      desc: true,
      remark: true,
    });
    return {
      fristTab: "baseInfo", // 默认打开第一个
      activeName: "baseInfo",
      tabs: [
        {
          label: "基础信息",
          name: "baseInfo",
        },
        // {
        //   label: "扩展信息",
        //   name: "extendInfo",
        // },
        {
          label: "关联信息",
          name: "relatedInfo",
        },
        {
          label: "附件信息",
          name: "attachmentInfo",
        },
      ],
      visibles: visibles,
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