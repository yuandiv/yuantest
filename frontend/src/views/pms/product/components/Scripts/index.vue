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
          :data="caseOptions"
          :props="{ label: 'number', children: 'children' }"
          :expand-on-click-node="false"
          :filter-node-method="filterNode"
          ref="scriptRef"
          node-key="id"
          highlight-current
          default-expand-all
          empty-text="加载中，请稍候"
          @node-click="handleNodeClick"
        >
          <!-- 添加自定义节点内容 -->
          <template #default="{ node, data }">
            <svg-icon :icon-class="getNodeIconClass(data)" />
            {{ node.label.toLowerCase() }}
          </template>
        </el-tree>
      </div>
    </el-col>
    <el-col :span="18" :xs="24">
      <y-code-editor
        ref="editorRef"
        v-model="form.script"
        language="python"
        readOnly
        style="height: 500px"
      />
    </el-col>
  </el-row>
</template>

<script setup>
import { getModule, treeselect } from "@/api/pms/module";
import { getTestCase } from "@/api/tms/testcase";

const route = useRoute();
const { proxy } = getCurrentInstance();

const form = ref({});
const nodeName = ref("");
const nodeType = ref("Module");
const caseOptions = ref([]);

/** 通过条件过滤节点 */
const filterNode = (value, data) => !value || data.name.includes(value);

/** 根据名称筛选模块树 */
watch(nodeName, (val) => {
  proxy.$refs.scriptRef.filter(val);
});

/** 查询模块下拉树结构 */
async function getCasesTreeNode() {
  try {
    const response = await treeselect({
      product: route.params.id,
      showcase: true,
    });
    let newLeafNode = response.data;
    addConftestToNonLeafNodes(newLeafNode);
    caseOptions.value = newLeafNode;
    if (caseOptions.value.length > 0) {
      handleNodeClick(caseOptions.value[0]);
    }
  } catch (error) {
    console.error("Failed to fetch tree node:", error);
  }
}

/** 节点单击事件 */
async function handleNodeClick(data) {
  nodeType.value = data.type;
  try {
    const res =
      data.type === "TestCase"
        ? await getTestCase(data.id)
        : await getModule(data.id);
    form.value = res.data;
  } catch (error) {
    console.error(`Failed to fetch ${data.type}:`, error);
  }
}

function addConftestToNonLeafNodes(data) {
  data.forEach((node) => {
    if (node.type != "TestCase") {
      node.children.push({
        number: "conftest",
        type: "TestCase",
      });
      addConftestToNonLeafNodes(node.children);
    }
  });
}

function getNodeIconClass(data) {
  return data.type === "TestCase" ? "code" : "folder";
}

onMounted(getCasesTreeNode);
</script>
