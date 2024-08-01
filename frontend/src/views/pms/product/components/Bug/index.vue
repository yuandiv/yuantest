<template>
  <el-row :gutter="20">
    <!-- 模块搜索 -->
    <el-col :span="6" :xs="24">
      <div>
        <el-input
          v-model="nodeName"
          placeholder="请输入过滤条件"
          clearable
          prefix-icon="Search"
          style="margin-bottom: 20px"
        />
      </div>
      <div>
        <el-tree
          class="tree-border"
          :data="moduleOptions"
          :props="{ label: 'name', children: 'children' }"
          :expand-on-click-node="false"
          :filter-node-method="filterNode"
          ref="caseRef"
          node-key="id"
          highlight-current
          default-expand-all
          empty-text="加载中，请稍候"
          @node-click="handleNodeClick"
        >
          <!-- 添加自定义节点内容 -->
          <template #default="{ node, data }">
            <svg-icon icon-class="folder" /> {{ node.label }}
          </template>
        </el-tree>
      </div>
    </el-col>
    <el-col :span="18" :xs="24">
      <bugs-card ref="bugsCardRef" :module="nodeId"></bugs-card>
    </el-col>
  </el-row>
</template>

<script setup>
import { treeselect } from "@/api/pms/module";
import BugsCard from "@/views/tms/bug/components/BugsCard";

const route = useRoute();
const { proxy } = getCurrentInstance();

const nodeName = ref("");
const moduleOptions = ref([]);
const nodeId = ref("");

const data = reactive({
  queryParams: {
    module: undefined,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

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
    handleNodeClick(moduleOptions.value[0]);
  } catch (error) {
    console.error("Failed to fetch tree node:", error);
  }
}

/** 节点单击事件 */
async function handleNodeClick(data) {
  queryParams.value.module = data.id;
  proxy.$refs.bugsCardRef.getList(queryParams.value);
}

onMounted(getTreeNode);
</script>
