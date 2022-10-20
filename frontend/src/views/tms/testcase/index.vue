<template>
  <div class="app-container">
    <splitpanes class="default-theme">
      <pane size="20" min-size="20">
        <el-card>
          <template #header>
            <div>
              <el-select
                :v-loading="loadingPro"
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
              <div class="context-menu-item" @click="refreshTreeNodes">
                <div>
                  <el-icon><Refresh /></el-icon>
                  刷新数据
                </div>
              </div>
              <div class="context-menu-item" @click="handleAddVersion">
                <div>添加版本</div>
              </div>
              <div class="context-menu-item" @click="handleAddModule">
                <div>添加模块</div>
              </div>
            </context-menu>
            <!-- 模块树型菜单 -->
            <el-tree
              accordion
              node-key="$treeNodeId"
              ref="moduleTreeRef"
              highlight-current
              :empty-text="emptyText"
              :v-loading="loadingTree"
              :data="moduleOptions"
              :props="{ value: 'id', label: 'label', children: 'children' }"
              :filter-node-method="handleFilterNode"
              :default-expanded-keys="defaultExpandedKeys"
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
          <testcase ref="testcaseRef" :queryParams="queryParams"></testcase>
        </el-card>
      </pane>
    </splitpanes>

    <!-- 添加或修改对话框 -->
    <add-item
      :open="open"
      :type="type"
      :title="title"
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
      version: undefined,
      module: undefined,
      name: undefined,
      status: undefined,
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
      defaultExpandedKeys: [],
      queryParams: queryParams,
      emptyText: "暂无数据，请在产品管理模块添加相应数据",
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
        listProduct({ nopaginate: true }).then((response) => {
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
    initTreeNodes() {
      let proId = 1; // 默认展示第一个产品
      this.defaultExpandedKeys = [proId];
      this.loadingPro = true;
      getProduct(proId)
        .then((response) => {
          this.productOptions = this.initOptions(proId, response.data.name);
          this.queryParams.product = proId;
          this.loadingPro = false;
        })
        .then(() => {
          this.refreshTreeNodes();
        });
    },

    /** 刷新树节点 */
    refreshTreeNodes() {
      this.show = false;
      this.loadingTree = true;
      treeselect(this.queryParams).then((response) => {
        this.moduleOptions = response.data;
        this.loadingTree = false;
      });
    },

    /** 树节点单击事件 */
    handleNodeClick(e,d,n,t) {
      console.log(d)
      if(d.isLeaf){
        this.queryParams.version = d.data.id;
        if(d.data.ntype=='module'){
          this.queryParams.module = d.data.id;
          this.$refs.testcaseRef.handleQuery()
        }
      }
    },

    /** 通过条件过滤节点  */
    handleFilterNode(value, data) {
      if (!value) return true;
      return data.label.indexOf(value) !== -1;
    },

    /** 树节点右键事件 */
    handleContextMenu(e, d, n, t) {
      this.show = true;
      this.pointerX = e.x;
      this.pointerY = e.y;
    },

    /** 添加版本 */
    handleAddVersion() {
      this.show = false;
      this.open = true;
      this.type = "version";
      this.title = "添加版本";
    },

    /** 添加模块 */
    handleAddModule() {
      this.show = false;
      this.open = true;
      this.type = "module";
      this.title = "添加模块";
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
    this.initTreeNodes();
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
