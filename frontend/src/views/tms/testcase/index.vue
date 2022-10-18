<template>
  <splitpanes class="default-theme">
    <pane size="20" min-size="20">
      <el-card show="hover">
        <template #header>
          <div>
            <el-select :loading="loadingPro" @visible-change="getProductOptions" @change="changeProductOptions"
              v-model="queryParams.product" placeholder="请选择产品名称" style="width: 100%">
              <el-option v-for="item in productOptions" :key="item.id" :label="item.name" :value="item.id" />
            </el-select>
          </div>
        </template>
        <div title="" class="tree-container">
          <!-- 树右键菜单 -->
          <y-context-menu :show="show" :offset="offset" @update:show="update => (show = update)">
            <el-menu small>
              <el-menu-item index="1" @click="handleAddVersion">
                <el-icon>
                  <plus />
                </el-icon>
                <span>添加版本</span>
              </el-menu-item>
              <el-menu-item index="2" @click="handleAddModule">
                <el-icon>
                  <plus />
                </el-icon>
                <span>添加模块</span>
              </el-menu-item>
            </el-menu>
          </y-context-menu>
          <!-- 模块树型菜单 -->
          <el-tree :loading="loadingTree" :data="moduleOptions" node-key="id"
            :props="{ value: 'id', label: 'label', children: 'children' }" :filter-node-method="filterNode"
            ref="moduleTreeRef" highlight-current accordion empty-text="未找到相关模块" @node-click="handleNodeClick"
            @node-contextmenu="handleContextMenu">
            <template #default="scope">
              <div>
                <svg-icon v-if="scope.data.ntype==='version'" icon-class="version" />
                <svg-icon v-else-if="scope.data.ntype==='module'" icon-class="module" />
                <span>{{ scope.data.label }}</span>
              </div>
            </template>
          </el-tree>
        </div>
      </el-card>
    </pane>
    <pane min-size="40">
      <el-card shaow="always">
        <list-testcase></list-testcase>
      </el-card>
    </pane>
  </splitpanes>

  <!-- 添加或修改对话框 -->
  <add-ver :open="openAddVer" :title="titleAddVer" @afterSumbit="afterAddVerSumbit" @beforeClose="beforeAddVerClose">
  </add-ver>

  <!-- 添加或修改对话框 -->
  <add-mod :open="openAddMod" :title="titleAddMod" @afterSumbit="afterAddModSumbit" @beforeClose="beforeAddModClose">
  </add-mod>

</template>

<script>
import {
  listTestCase,
  getTestCase,
  delTestCase,
  addTestCase,
  updateTestCase,
} from "@/api/tms/testcase";
import { listUser } from "@/api/system/user";
import { listProduct } from "@/api/pms/product";
import { treeselect } from "@/api/pms/version";
import { Splitpanes, Pane } from "splitpanes";
import "splitpanes/dist/splitpanes.css";
import listTestcase from './components/ListTestcase'
import YContextMenu from '@/components/YContextMenu'
import AddVer from '@/views/pms/version/components/AddVer'
import AddMod from '@/views/pms/module/components/AddMod'


export default {
  name: "TestCases",
  components: { Splitpanes, Pane, listTestcase, YContextMenu, AddVer, AddMod },
  data() {
    const dicts = this.useDict("tms_testcase_type", "sys_normal_disable");
    const queryParams = ref({
      page: 1,
      limit: 10,
      product: undefined,
    });

    return {
      show: false,
      dicts: dicts,
      pointerX: 0,
      pointerY: 0,
      loadingPro: false,
      loadingTree: false,
      openAddVer: false,
      openAddMod: false,
      titleAddVer: "",
      titleAddMod: "",
      moduleOptions: {},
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
    }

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
      this.getTreeNodes()
    },

    /** 查询部门下拉树结构 */
    getTreeNodes() {
      this.loadingTree = true
      treeselect(this.queryParams).then((response) => {
        this.moduleOptions = response.data;
        this.loadingTree = false
      });
    },

    /** 树节点单击事件 */
    handleNodeClick(data) {
      this.queryParams.module = data.id;
      console.log(this.queryParams)
    },

    /** 通过条件过滤节点  */
    filterNode(value, data) {
      if (!value) return true;
      return data.label.indexOf(value) !== -1;
    },

    handleContextMenu(e, d, n, t) {
      console.log(e)
      console.log(e.y)
      this.show = true;
      this.pointerX = e.x
      this.pointerY = e.y
    },

    handleAddVersion() {
      console.log('add vesion')
      this.openAddVer = true;
      this.titleAddVer = "添加版本";
    },

    handleAddModule() {
      console.log('add module')
      this.openAddMod = true;
      this.titleAddMod = "添加模块";
    },
  },
  mounted() {
    this.getTreeNodes();
  },

  /** 添加/修改对象后触发事件 */
  afterAddVerSumbit() {
    // this.refreshTree();
    this.openAddVer = false;
  },

  /** 关闭添加/修改对话框前触发事件 */
  beforeAddVerClose() {
    this.openAddVer = false;
  },

  /** 添加/修改对象后触发事件 */
  afterAddModSumbit() {
    // this.refreshTree();
    this.openAddMod = false;
  },

  /** 关闭添加/修改对话框前触发事件 */
  beforeAddModClose() {
    console.log(' before add mode close')
    this.openAddMod = false;
  },
};
</script>