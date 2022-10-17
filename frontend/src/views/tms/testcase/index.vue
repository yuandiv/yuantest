<template>
  <div class="app-container">
    <el-row :gutter="20">
      <el-col :span="4" :xs="24">
        <div>
          <el-select :loading="loadingPro" @visible-change="getProductOptions" @change="changeProductOptions"
            v-model="queryParams.product" placeholder="请选择产品名称">
            <el-option v-for="item in productOptions" :key="item.id" :label="item.name" :value="item.id" />
          </el-select>
        </div>
        <div>
          <el-tree :loading="loadingTree" :data="deptOptions" :props="{ label: 'label', children: 'children' }"
            :expand-on-click-node="false" :filter-node-method="filterNode" ref="deptTreeRef" highlight-current
            default-expand-all @node-click="handleNodeClick" />
        </div>
      </el-col>
    </el-row>

  </div>
</template>

<script>
import { treeselect } from "@/api/pms/version";
import { listProduct } from "@/api/pms/product";

export default {
  name: "Requirement",
  components: {},
  data() {
    const queryParams = ref({
      page: 1,
      limit: 10,
      product: undefined,
      testcase: undefined,
    });
    return {
      loadingPro: false,
      loadingTree: false,
      deptOptions: [],
      productOptions: [],
      queryParams: queryParams
    }
  },
  methods: {
    /** 获取产品列表 */
    getProductOptions(val) {
      if (val) {
        this.loadingPro = true;
        listProduct().then((response) => {
          this.loadingPro = false;
          this.productOptions = response.data;
        });
      }
    },

    /** 获取选中的产品对象信息 */
    changeProductOptions(val) {
      this.queryParams.product = val;
      this.getTreeselect()
    },

    /** 通过条件过滤节点  */
    filterNode(value, data){
      if (!value) return true;
      return data.label.indexOf(value) !== -1;
    },

    /** 节点单击事件 */
    handleNodeClick(data) {
      this.queryParams.testcase = data.id;
      console.log(this.queryParams)
    },

    /** 查询部门下拉树结构 */
    getTreeselect() {
      this.loadingTree = true
      treeselect(this.queryParams).then((response) => {
        console.log(this.queryParams)
        console.log(response.data)
        this.deptOptions = response.data;
        this.loadingTree = false
      });
    }
  },
  mounted() {
    this.getTreeselect();
  },
}
</script>
