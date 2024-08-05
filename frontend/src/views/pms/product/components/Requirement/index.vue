<template>
  <el-row :gutter="20">
    <!-- 模块搜索 -->
    <el-col :span="6" :xs="24">
      <div>
        <el-input v-model="nodeName" placeholder="请输入过滤条件" clearable prefix-icon="Search" />
      </div>
      <div>
        <el-tree class="tree-border" :data="moduleOptions" :props="{ label: 'name', children: 'children' }"
          :expand-on-click-node="false" :filter-node-method="filterNode" ref="caseRef" node-key="id" highlight-current
          default-expand-all empty-text="加载中，请稍候" @node-click="handleNodeClick">
          <!-- 添加自定义节点内容 -->
          <template #default="{ node, data }">
            <svg-icon icon-class="folder" /> {{ node.label }}
          </template>
        </el-tree>
      </div>
    </el-col>
    <el-col :span="18" :xs="24">
      <reqs-card ref="reqsCardRef" :module="module"></reqs-card>
    </el-col>
  </el-row>
</template>

<script setup>
import { treeselect } from "@/api/pms/module";
import ReqsCard from "@/views/pms/requirement/components/ReqsCard";

const route = useRoute();
const { proxy } = getCurrentInstance();

const nodeName = ref("");
const moduleOptions = ref([]);
const module = ref(undefined);

/** 通过条件过滤节点 */
const filterNode = (value, data) => !value || data.name.includes(value);

/** 根据名称筛选模块树 */
watch(nodeName, (val) => {
  proxy.$refs.caseRef.filter(val);
});

/** 查询模块下拉树结构 */
async function getTreeNode() {
  try {
    const response = await treeselect({
      product: route.params.id,
      showcase: false,
    });
    moduleOptions.value = response.data;
    if (moduleOptions.value.length > 0) {
      handleNodeClick(moduleOptions.value[0]); // 默认选择第一个节点
    }
  } catch (error) {
    console.error("Failed to fetch tree node:", error);
  }
}

/** 节点单击事件 */
async function handleNodeClick(data) {
  module.value = data.id
  console.log(module.value)
  // proxy.$refs.reqsCardRef.getList()
}

onMounted(getTreeNode);
</script>
