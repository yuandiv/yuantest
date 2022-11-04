<template>
  <div class="app-container">
    <splitpanes class="default-theme">
      <pane size="20" min-size="20">
        <el-card>
          <template #header>
            <div style="
                display: flex;
                justify-content: space-between;
                align-items: center;
              ">
              <el-select :v-loading="loadingPro" @visible-change="getProductOptions" @change="changeProductOptions"
                v-model="queryParams.product" placeholder="请选择产品名称" style="width: 100%">
                <el-option v-for="item in productOptions" :key="item.id" :label="item.name" :value="item.id" />
              </el-select>
              <el-dropdown @command="handleCommand" trigger="click">
                <el-button icon="MoreFilled"></el-button>
                <template #dropdown>
                  <el-dropdown-menu>
                    <el-dropdown-item command="protocolType">协议类型</el-dropdown-item>
                    <el-dropdown-item command="protocolField">协议字段</el-dropdown-item>
                  </el-dropdown-menu>
                </template>
              </el-dropdown>
            </div>
          </template>
          <div title="" class="tree-container">
            <!-- 树右键菜单 -->
            <context-menu :show="show" :offset="offset" @update:show="(update) => (show = update)">
              <div class="context-menu-item" @click="refreshTreeNodes">
                <div>
                  <el-icon>
                    <Refresh />
                  </el-icon>
                  刷新数据
                </div>
              </div>
              <div class="context-menu-item" @click="handleAddModule">
                <div>
                  <el-icon>
                    <Plus />
                  </el-icon>新增模块
                </div>
              </div>
            </context-menu>
            <!-- 模块树型菜单 -->
            <el-tree accordion node-key="$treeNodeId" ref="moduleTreeRef" highlight-current :empty-text="emptyText"
              :v-loading="loadingTree" :data="moduleOptions"
              :props="{ value: 'id', label: 'label', children: 'children' }" :filter-node-method="handleFilterNode"
              :default-expanded-keys="defaultExpandedKeys" @node-click="handleNodeClick"
              @node-contextmenu="handleContextMenu">
              <template #default="scope">
                <div>
                  <svg-icon v-if="scope.data.ntype === 'version'" icon-class="version" />
                  <svg-icon v-else-if="scope.data.ntype === 'module'" icon-class="module" />
                  <span>{{ scope.data.label }}</span>
                </div>
              </template>
            </el-tree>
          </div>
        </el-card>
      </pane>
      <pane min-size="40">
        <el-card shaow="always">
          <testcase ref="testcaseRef" :queryParams="queryParams"></testcase>
        </el-card>
      </pane>
    </splitpanes>

    <!-- 添加或修改对话框 -->
    <add-mod :open="open" :title="title" :addMethod="addModule" @afterSumbit="afterSumbit" @beforeClose="beforeClose">
    </add-mod>
  </div>
</template>

<script setup name="Protocol">
import { getProduct, listProduct } from "@/api/pms/product";
import { treeselect, addModule } from "@/api/pms/module";
import { Splitpanes, Pane } from "splitpanes";
import "splitpanes/dist/splitpanes.css";
import ContextMenu from "@/components/ContextMenu";
import Testcase from "./components/Testcase";
import AddMod from "@/views/pms/module/components/AddMod";

const { proxy } = getCurrentInstance();

const show = ref(false)
const open = ref(false)
const title = ref("")
const pointerX = ref(0)
const pointerY = ref(0)
const loadingPro = ref(false)
const loadingTree = ref(false)
const moduleOptions = ref([])
const productOptions = ref([])
const defaultExpandedKeys = ref([])
const emptyText = ref("数据加载中，请稍后")

const data = reactive({
  queryParams: {
    protocol: true,
    product: undefined,
    version: undefined,
    module: undefined,
    name: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  }
});

const { queryParams } = toRefs(data);

const offset = computed(() => {
  return {
    left: pointerX.value,
    top: pointerY.value,
  };
})

/** 获取产品列表 */
function getProductOptions(val) {
  if (val) {
    loadingPro.value = true;
    listProduct({ nopaginate: true }).then((response) => {
      productOptions.value = response.data;
      loadingPro.value = false;
    });
  }
}

/** 获取选中的产品对象信息 */
function changeProductOptions(val) {
  queryParams.value.product = val;
  refreshTreeNodes();
}

/** 更多操作选项 */
function handleCommand(command) {
  proxy.$tab.openPage(command == 'protocolField' ? { path: "/stms/protocol-field" } : { path: "/stms/protocol-type" });
}

/** 查询部门下拉树结构 */
function initTreeNodes() {
  let proId = 1; // 默认展示第一个产品
  getProduct(proId)
    .then((response) => {
      queryParams.value.product = proId;
      defaultExpandedKeys.value = [proId];
      productOptions.value = proxy.initOptions(proId, response.data.name);
      refreshTreeNodes();
    })
    .catch((r) => {
      proxy.$modal.msgWarning("未查询到产品信息");
    });
}

/** 刷新树节点 */
function refreshTreeNodes() {
  show.value = false;
  loadingTree.value = true;
  treeselect(queryParams.value).then((response) => {
    moduleOptions.value = response.data;
    loadingTree.value = false;
  });
}

/** 树节点单击事件 */
function handleNodeClick(e, d, n, t) {
  if (d.isLeaf) {
    console.log(d)
    queryParams.value.field = d.data.id;
    if (d.data.ntype == "module") {
      queryParams.value.module = d.data.id;
      proxy.$refs.testcaseRef.handleQuery();
    }
  }
}

/** 通过条件过滤节点  */
function handleFilterNode(value, data) {
  if (!value) return true;
  return data.label.indexOf(value) !== -1;
}

/** 树节点右键事件 */
function handleContextMenu(e, d, n, t) {
  show.value = true;
  pointerX.value = e.x;
  pointerY.value = e.y;
}

/** 添加模块 */
function handleAddModule() {
  show.value = false;
  open.value = true;
  type.value = "module";
  title.value = "添加模块";
}

/** 添加/修改对象后触发事件 */
function afterSumbit() {
  open.value = false;
  refreshTreeNodes();
}

/** 关闭添加/修改对话框前触发事件 */
function beforeClose() {
  open.value = false;
}
initTreeNodes();
</script>

<style lang="scss" scoped>
.context-menu-item {
  display: block;
  line-height: 34px;
  text-align: center;
}

.context-menu-item:not(:last-child) {
  border-bottom: 1px solid rgba(0, 0, 0, 0.1);
}

.context-menu-item :hover {
  cursor: pointer;
  background: #66b1ff;
  border-color: #66b1ff;
  color: #fff;
}
</style>
