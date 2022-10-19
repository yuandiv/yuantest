<template>
  <div class="app-container">
    <splitpanes class="default-theme">
      <pane size="20" min-size="20">
        <el-card>
          <template #header>
            <div>
              <el-select
                :loading="loadingPro"
                @visible-change="getProductOptions"
                @change="changeProductOptions"
                v-model="queryParams.product"
                placeholder="请选择产品名称"
                style="width: 100%"
              >
                <el-option
                  v-for="item in productOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </div>
          </template>
          <div title="" class="tree-container">
            <!-- 树右键菜单 -->
            <context-menu
              :show="show"
              :offset="offset"
              @update:show="(update) => (show = update)"
            >
              <div class="context-menu-item" @click="handleAddVersion">
                <svg-icon icon-class="version" class="svg-icon" />
                <span>添加版本</span>
              </div>
              <div class="context-menu-item" @click="handleAddModule">
                <svg-icon icon-class="module" class="svg-icon" />
                <span>添加模块</span>
              </div>
            </context-menu>
            <!-- 模块树型菜单 -->
            <el-tree
              :loading="loadingTree"
              :data="moduleOptions"
              node-key="id"
              :props="{ value: 'id', label: 'label', children: 'children' }"
              :filter-node-method="handleFilterNode"
              ref="moduleTreeRef"
              highlight-current
              accordion
              @node-click="handleNodeClick"
              @node-contextmenu="handleContextMenu"
            >
              <template #default="scope">
                <div>
                  <svg-icon
                    v-if="scope.data.ntype === 'version'"
                    icon-class="version"
                  />
                  <svg-icon
                    v-else-if="scope.data.ntype === 'module'"
                    icon-class="module"
                  />
                  <span>{{ scope.data.label }}</span>
                </div>
              </template>
            </el-tree>
          </div>
        </el-card>
      </pane>
      <pane min-size="40">
        <el-card shaow="always">
          <testcase></testcase>
        </el-card>
      </pane>
    </splitpanes>

    <!-- 添加或修改对话框 -->
    <add-item
      :id="id"
      :open="open"
      type="version"
      :title="title"
      :operType="operType"
      @afterSumbit="afterSumbit"
      @beforeClose="beforeClose"
    >
    </add-item>
  </div>
</template>

<script>
import { getProduct, listProduct } from "@/api/pms/product";
import { treeselect } from "@/api/pms/version";
import { Splitpanes, Pane } from "splitpanes";
import "splitpanes/dist/splitpanes.css";
import Testcase from "./components/Testcase";
import ContextMenu from "@/components/ContextMenu";
import AddItem from "@/views/components/AddItem";

export default {
  name: "TestCases",
  components: { Splitpanes, Pane, Testcase, ContextMenu, AddItem },
  data() {
    const dicts = this.useDict("tms_tc_type", "sys_normal_disable");
    const queryParams = ref({
      page: 1,
      limit: 10,
      product: undefined,
    });

    return {
      show: false,
      open: false,
      type: "version",
      title: "",
      dicts: dicts,
      pointerX: 0,
      pointerY: 0,
      loadingPro: false,
      loadingTree: false,
      moduleOptions: [],
      productOptions: [],
      queryParams: queryParams,
    };
  },
  computed: {
    offset() {
      return {
        left: this.pointerX,
        top: this.pointerY,
      };
    },
  },
  methods: {
    /** 获取产品列表 */
    getProductOptions(val) {
      if (val) {
        this.loadingPro = true;
        listProduct(this.queryParams).then((response) => {
          this.productOptions = response.data;
          this.loadingPro = false;
        });
      }
    },

    /** 获取选中的产品对象信息 */
    changeProductOptions(val) {
      this.queryParams.product = val;
      this.refreshTreeNodes();
    },

    /** 查询部门下拉树结构 */
    getTreeNodes() {
      this.refreshTreeNodes();
    },

    /** 刷新树节点 */
    refreshTreeNodes() {
      this.loadingTree = true;
      treeselect(this.queryParams).then((response) => {
        this.moduleOptions = response.data;
        this.loadingTree = false;
      });
    },

    /** 树节点单击事件 */
    handleNodeClick(data) {
      this.queryParams.module = data.id;
    },

    /** 通过条件过滤节点  */
    handleFilterNode(value, data) {
      if (!value) return true;
      return data.label.indexOf(value) !== -1;
    },

    handleContextMenu(e, d, n, t) {
      this.show = true;
      this.pointerX = e.x;
      this.pointerY = e.y;
    },

    handleAddVersion() {
      this.show = false;
      this.open = true;
      this.title = "添加版本";
    },

    handleAddModule() {
      this.show = false;
      this.open = true;
      this.type = "module";
      this.titleAddMod = "添加模块";
    },

    /** 添加/修改对象后触发事件 */
    afterSumbit() {
      this.open = false;
      this.refreshTreeNodes();
    },

    /** 关闭添加/修改对话框前触发事件 */
    beforeClose() {
      this.open = false;
    },
  },
  mounted() {
    this.getTreeNodes();
  },
};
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
