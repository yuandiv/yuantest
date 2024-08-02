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
        />
      </div>
      <div>
        <el-tree
          class="tree-border"
          :data="caseOptions"
          :props="{ label: 'number', children: 'children' }"
          :expand-on-click-node="true"
          :filter-node-method="filterNode"
          ref="scriptTreeRef"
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
      <div>
        <el-button
          v-if="nodeType === NODE_TYPES.TESTCASE"
          @click="toggleGenerateTemplate"
          >生成模板</el-button
        >
        <el-button @click="toggleScriptEdit">{{ editButtonText }}</el-button>
        <el-button @click="toggleScriptSave">保存</el-button>
      </div>
      <div style="margin-top: 5px">
        <y-code-editor
          ref="editorRef"
          v-model="form.script"
          language="python"
          :readOnly="readOnly"
          style="height: 600px"
        />
      </div>
    </el-col>
  </el-row>
</template>

<script setup>
import { getModule, updateModule, treeselect } from "@/api/pms/module";
import { getTestCase, updateTestCase, getTemplate } from "@/api/tms/testcase";

const route = useRoute();
const { proxy } = getCurrentInstance();

const form = ref({});
const nodeName = ref("");
const nodeType = ref("Module");
const caseOptions = ref([]);
const readOnly = ref(true);

const NODE_TYPES = {
  TESTCASE: "TestCase",
  MODULE: "Module",
  CONFTEST: "ConfTest",
};

/** 通过条件过滤节点 */
const filterNode = (value, data) => !value || data.name.includes(value);

const editButtonText = computed(() => (readOnly.value ? "编辑" : "只读"));

/** 根据名称筛选模块树 */
watch(nodeName, (val) => {
  proxy.$refs.scriptTreeRef.filter(val);
});

/** 查询模块下拉树结构 */
async function getCasesTreeNode() {
  try {
    const response = await treeselect({
      product: route.params.id,
      showcase: true,
    });
    processTreeData(response.data);
  } catch (error) {
    console.error("Failed to fetch tree node:", error.message);
  }
}

/** 转换树节点 */
function processTreeData(treeNodes) {
  addConftestToNonLeafNodes(treeNodes);
  const rootTreeNode = { id: 0, number: "scripts", children: treeNodes };
  caseOptions.value.push(rootTreeNode);
  if (caseOptions.value.length > 0) {
    handleNodeClick(caseOptions.value[0]);
  }
}

/** 节点单击事件 */
async function handleNodeClick(node) {
  try {
    nodeType.value = node.type;
    if (nodeType.value != NODE_TYPES.MODULE) {
      const response =
        nodeType.value === NODE_TYPES.CONFTEST
          ? await getModule(node.id)
          : await getTestCase(node.id);
      form.value = response.data;
    }
  } catch (error) {
    console.error(`Failed to fetch ${node.type}:`, error.message);
  }
}

/** 添加叶子节点 */
function addConftestToNonLeafNodes(nodes) {
  nodes.forEach((node) => {
    if (node.type == NODE_TYPES.MODULE) {
      node.children.push({
        id: node.id,
        number: "conftest",
        type: NODE_TYPES.CONFTEST,
      });
      addConftestToNonLeafNodes(node.children);
    }
  });
}

function getNodeIconClass(node) {
  return node.type === NODE_TYPES.MODULE ? "folder" : "code";
}

function toggleScriptEdit() {
  readOnly.value = !readOnly.value;
}

function toggleGenerateTemplate() {
  getTemplate(form.value.id).then((response) => {
    form.value.script = response.data;
  });
}

function toggleScriptSave() {
  if (!form.value) return;
  const updateFn =
    nodeType.value === NODE_TYPES.CONFTEST ? updateModule : updateTestCase;
  updateFn(form.value).then((res) => {
    proxy.$modal.msgSuccess("保存成功");
  });
}

onMounted(getCasesTreeNode);
</script>
