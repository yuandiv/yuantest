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
      <el-form-item label="产品名称" prop="product">
        <el-select
          :loading="loadingPro"
          @visible-change="getProductOptions"
          v-model="queryParams.product"
          placeholder="请选择产品名称"
          filterable
          clearable
        >
          <el-option
            v-for="item in productOptions"
            :key="item.id"
            :label="item.name"
            :value="item.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="需求名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入需求名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="需求状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="请选择需求状态"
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
          v-hasPermi="['pms:req:add']"
          >新增
        </el-button>
      </el-col>
      <right-toolbar
        v-model:showSearch="showSearch"
        @queryTable="getList"
        :columns="columns"
      ></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table
      v-loading="loadingReq"
      :data="requirementList"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column
        label="ID"
        width="100"
        align="center"
        prop="id"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="优先级"
        width="100"
        align="center"
        prop="priority"
        v-if="columns[1].visible"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <dict-tag
            :options="dicts['sys_priority_level']"
            :value="scope.row.priority"
          />
        </template>
      </el-table-column>

      <el-table-column
        label="需求名称"
        align="center"
        prop="name"
        v-if="columns[2].visible"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <router-link
            :to="'/pms/requirement-info/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.name }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="所属产品"
        width="100"
        align="center"
        prop="product_name"
        v-if="columns[3].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="所属模块"
        align="center"
        prop="module_name"
        v-if="columns[4].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="类别"
        align="center"
        prop="type"
        v-if="columns[5].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="dicts['pms_req_type']" :value="scope.row.type" />
        </template>
      </el-table-column>
      <el-table-column
        label="需求来源"
        align="center"
        prop="cfrom"
        v-if="columns[6].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <dict-tag
            :options="dicts['pms_req_cfrom']"
            :value="scope.row.cfrom"
          />
        </template>
      </el-table-column>
      <el-table-column
        label="状态"
        align="center"
        prop="status"
        v-if="columns[7].visible"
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
        label="创建人"
        align="center"
        prop="creator_name"
        v-if="columns[8].visible"
        sortable
        :show-overflow-tooltip="true"
      />
      <el-table-column
        label="创建时间"
        align="center"
        prop="create_time"
        v-if="columns[9].visible"
        width="160"
        sortable
        :show-overflow-tooltip="true"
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
              v-hasPermi="['pms:req:edit']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="变更" placement="top">
            <el-button
              link
              type="primary"
              icon="Switch"
              @click="handleChange(scope.row)"
              v-hasPermi="['pms:req:change']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="添加用例" placement="top">
            <el-button
              link
              type="primary"
              icon="Connection"
              @click="handleAddCase(scope.row)"
              v-hasPermi="['pms:req:addcase']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="关闭" placement="top">
            <el-button
              link
              type="primary"
              icon="SwitchButton"
              @click="handleClose(scope.row)"
              v-hasPermi="['pms:req:close']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              link
              type="primary"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['pms:req:remove']"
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
    <add-req
      :id="id"
      :open="open"
      :title="title"
      :operType="operType"
      @afterSumbit="afterSumbit"
      @beforeClose="beforeClose"
    >
    </add-req>
  </div>
</template>

<script>
import { listRequirement, delRequirement } from "@/api/pms/requirement";
import { listProduct } from "@/api/pms/product";
import AddReq from "../components/AddReq";

export default {
  name: "Requirement",
  components: { AddReq },
  data() {
    const dicts = this.useDict(
      "sys_normal_disable",
      "sys_priority_level",
      "pms_req_cfrom",
      "pms_req_type"
    );
    const queryParams = ref({
      page: 1,
      limit: 10,
      product: undefined,
      name: undefined,
      status: undefined,
    });
    const columns = ref([
      { key: 0, label: `ID`, visible: true },
      { key: 1, label: `优先级`, visible: true },
      { key: 2, label: `需求名称`, visible: true },
      { key: 3, label: `所属产品`, visible: true },
      { key: 4, label: `所属模块`, visible: true },
      { key: 5, label: `类别`, visible: true },
      { key: 6, label: `来源`, visible: true },
      { key: 7, label: `状态`, visible: true },
      { key: 8, label: `创建人`, visible: true },
      { key: 9, label: `创建时间`, visible: true },
    ]);

    return {
      id: null,
      ids: [],
      form: {},
      open: false,
      title: "",
      total: 0,
      dicts: dicts,
      single: true,
      columns: columns,
      loadingReq: false,
      loadingPro: false,
      multiple: true,
      operType: "add",
      dateRange: [],
      showSearch: true,
      queryParams: queryParams,
      productOptions: [],
      requirementList: [],
    };
  },
  methods: {
    /** 查询列表 */
    getList() {
      this.loadingReq = true;
      listRequirement(this.addDateRange(this.queryParams, this.dateRange)).then(
        (response) => {
          this.loadingReq = false;
          this.requirementList = response.data;
          this.total = response.total;
        }
      );
    },

    /** 获取产品列表 */
    getProductOptions(val) {
      if (val) {
        this.loadingPro = true;
        listProduct({ nopaginate: true }).then((response) => {
          this.loadingPro = false;
          this.productOptions = response.data;
        });
      }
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
      this.title = "添加需求";
    },

    /** 修改按钮操作 */
    handleEdit(row) {
      this.id = row.id || this.ids;
      this.operType = "update";
      this.open = true;
      this.title = "修改需求";
    },

    /** 变更操作 */
    handleChange(row) {
      this.id = row.id || this.ids;
      this.open = true;
      this.title = "变更需求";
      this.operType = 'change'
    },

    /** 添加用例操作 */
    handleAddCase(row){
      this.id = row.id || this.ids;
      this.open = true;
      this.title = "添加用例";
      this.operType = 'addcase'
    },

     /** 关闭操作 */
    handleClose(row){
      this.id = row.id || this.ids;
    },

    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal
        .confirm('是否确认删除需求编号为"' + ids + '"的数据项?')
        .then(() => {
          return delRequirement(ids);
        })
        .then(() => {
          this.getList();
          this.$modal.msgSuccess("删除成功");
        })
        .catch(() => {});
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