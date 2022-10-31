<template>
  <div class="app-container">
    <!--对象搜索树型列表-->
    <el-form
      :model="queryParams"
      ref="queryRef"
      :inline="true"
      v-show="showSearch"
      label-width="68px"
    >
      <el-form-item label="产品名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入产品名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>

      <el-form-item label="产品类型" prop="type">
        <el-input
          v-model="queryParams.type"
          placeholder="请输入产品类型"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="产品状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="请选择产品状态"
          clearable
        >
          <el-option
            v-for="dict in dicts['sys_normal_disable']"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="创建时间" style="width: 308px">
        <el-date-picker
          v-model="dateRange"
          value-format="YYYY-MM-DD"
          type="daterange"
          range-separator="-"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
        ></el-date-picker>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery"
          >搜索</el-button
        >
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!--对象操作-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Plus"
          @click="handleAdd"
          v-hasPermi="['pms:pro:add']"
          >新增</el-button
        >
      </el-col>
      <right-toolbar
        v-model:showSearch="showSearch"
        @queryTable="getList"
        :columns="columns"
      ></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table
      v-loading="loadingPro"
      :data="productList"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column
        label="产品编号"
        width="100"
        align="center"
        prop="number"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="产品名称"
        align="center"
        prop="name"
        v-if="columns[1].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="'/pms/product-info/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.name }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="产品类型"
        align="center"
        prop="type"
        v-if="columns[2].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag
            :options="dicts['pms_product_type']"
            :value="scope.row.type"
          />
        </template>
      </el-table-column>
      <el-table-column
        label="产品描述"
        align="center"
        prop="desc"
        v-if="columns[3].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="备注"
        align="center"
        prop="remark"
        v-if="columns[4].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="状态"
        align="center"
        prop="status"
        v-if="columns[5].visible"
        sortable
      >
        <template #default="scope">
          <dict-tag
            :options="dicts['sys_normal_disable']"
            :value="scope.row.status"
          />
        </template>
      </el-table-column>
      <el-table-column
        label="创建时间"
        align="center"
        prop="create_time"
        v-if="columns[6].visible"
        sortable
        width="160"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>
      <el-table-column
        label="操作"
        align="center"
        width="200"
        class-name="small-padding fixed-width"
      >
        <template #default="scope">
          <el-tooltip content="修改" placement="top">
            <el-button
              link
              type="primary"
              icon="Edit"
              @click="handleEdit(scope.row)"
              v-hasPermi="['pms:pro:edit']"
            >
            </el-button>
          </el-tooltip>
        </template>
      </el-table-column>
    </el-table>

    <!--列表分页-->
    <pagination
      v-show="total > 0"
      :total="total"
      v-model:page="queryParams.page"
      v-model:limit="queryParams.limit"
      @pagination="getList"
    />

    <!-- 添加或修改对话框 -->
    <add-pro
      :id="id"
      :open="open"
      :title="title"
      :dicts="dicts"
      :operType="operType"
      :getMethod="getMethod"
      :addMethod="addMethod"
      :updateMethod="updateMethod"
      @afterSumbit="afterSumbit"
      @beforeClose="beforeClose"
    >
    </add-pro>
  </div>
</template>

<script>
import {
  listProduct,
  getProduct,
  addProduct,
  updateProduct,
} from "@/api/pms/product";
import AddPro from "@/views/components/AddPro";

export default {
  name: "Product",
  components: { AddPro },
  data() {
    const dicts = this.useDict("pms_product_type", "sys_normal_disable");
    const queryParams = ref({
      page: 1,
      limit: 10,
      name: undefined,
      number: undefined,
      status: undefined,
    });
    const columns = ref([
      { key: 0, label: `产品编号`, visible: true },
      { key: 1, label: `产品名称`, visible: true },
      { key: 2, label: `产品类型`, visible: true },
      { key: 3, label: `产品描述`, visible: false },
      { key: 4, label: `备注`, visible: false },
      { key: 5, label: `状态`, visible: true },
      { key: 6, label: `创建时间`, visible: true },
    ]);

    return {
      id: undefined,
      ids: [],
      form: {},
      open: false,
      title: "",
      total: 0,
      dicts: dicts,
      single: true,
      columns: columns,
      loadingPro: false,
      multiple: true,
      operType: "add",
      dateRange: [],
      showSearch: true,
      queryParams: queryParams,
      productList: [],
      getMethod: getProduct,
      addMethod: addProduct,
      updateMethod: updateProduct,
    };
  },
  methods: {
    /** 查询列表 */
    getList() {
      this.loadingPro = true;
      listProduct(this.addDateRange(this.queryParams, this.dateRange)).then(
        (response) => {
          this.loadingPro = false;
          this.productList = response.data;
          this.total = response.total;
        }
      );
    },

    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.page = 1;
      this.getList();
    },

    /** 重置按钮操作 */
    resetQuery() {
      this.dateRange = [];
      this.resetForm("queryRef");
      this.handleQuery();
    },

    /** 多选框选中数据 */
    handleSelectionChange(selection) {
      this.ids = selection.map((item) => item.id);
      this.single = selection.length != 1;
      this.multiple = !selection.length;
    },

    /** 新增按钮操作 */
    handleAdd() {
      this.operType = "add";
      this.open = true;
      this.title = "添加产品";
    },

    /** 修改按钮操作 */
    handleEdit(row) {
      this.id = row.id || this.ids;
      this.operType = "update";
      this.open = true;
      this.title = "修改产品";
    },

    /** 添加/修改对象后触发事件 */
    afterSumbit() {
      this.getList();
      this.open = false;
    },

    /** 关闭添加/修改对话框前触发事件 */
    beforeClose() {
      this.open = false;
    },
  },

  mounted() {
    this.getList();
  },
};
</script>
