<template>
  <div>
    <!--对象搜索树型列表-->
    <el-form
      :model="queryParams"
      ref="queryRef"
      :inline="true"
      v-show="showSearch"
      label-width="68px"
    >
      <el-form-item label="用例名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入用例名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="用例类型" prop="type">
        <el-select
          v-model="queryParams.type"
          placeholder="请选择用例状态"
          clearable
        >
          <el-option
            v-for="dict in dicts['tms_tc_type']"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="用例状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="请选择用例状态"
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
          v-hasPermi="['pms:tc:add']"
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
      v-loading="loadingTc"
      :data="testcaseList"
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
        prop="level"
        v-if="columns[1].visible"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <dict-tag
            :options="dicts['sys_priority_level']"
            :value="scope.row.level"
          />
        </template>
      </el-table-column>

      <el-table-column
        label="用例编号"
        align="center"
        prop="number"
        v-if="columns[2].visible"
        sortable
        :show-overflow-tooltip="true"
      >
        <template #default="scope">
          <router-link
            :to="'/tms/testcase-info/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.number }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="用例名称"
        width="100"
        align="center"
        prop="name"
        v-if="columns[3].visible"
        :show-overflow-tooltip="true"
        sortable
      />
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
        label="类型"
        align="center"
        prop="type"
        v-if="columns[5].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <dict-tag :options="dicts['tms_tc_type']" :value="scope.row.type" />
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
              v-hasPermi="['pms:tc:edit']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              link
              type="primary"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['pms:tc:remove']"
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
    <add-case
      :id="id"
      :open="open"
      :dicts="dicts"
      :title="title"
      :operType="operType"
      :getMethod="getMethod"
      :addMethod="addMethod"
      :updateMethod="updateMethod"
      @afterSumbit="afterSumbit"
      @beforeClose="beforeClose"
    >
    </add-case>
  </div>
</template>

<script>
import {
  listTestCase,
  getTestCase,
  addTestCase,
  updateTestCase,
  delTestCase,
} from "@/api/tms/testcase";
import { listProduct } from "@/api/pms/product";
import AddCase from "@/views/components/AddCase";

export default {
  name: "TestCase",
  components: { AddCase },
  data() {
    const dicts = this.useDict(
      "sys_normal_disable",
      "sys_priority_level",
      "tms_tc_stage",
      "tms_tc_type",
      "sys_yes_no"
    );
    const columns = ref([
      { key: 0, label: `ID`, visible: true },
      { key: 1, label: `优先级`, visible: true },
      { key: 2, label: `用例名称`, visible: true },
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
      loadingTc: false,
      loadingPro: false,
      multiple: true,
      operType: "add",
      dateRange: [],
      showSearch: false,
      testcaseList: [],
      getMethod: getTestCase,
      addMethod: addTestCase,
      updateMethod: updateTestCase,
    };
  },
  props: {
    queryParams: {
      type: Object,
      default: {},
    },
  },
  methods: {
    /** 查询列表 */
    getList() {
      this.loadingTc = true;
      listTestCase(this.addDateRange(this.queryParams, this.dateRange)).then(
        (response) => {
          this.loadingTc = false;
          this.testcaseList = response.data;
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
      this.title = "添加用例";
    },

    /** 修改按钮操作 */
    handleEdit(row) {
      this.id = row.id || this.ids;
      this.operType = "update";
      this.open = true;
      this.title = "修改用例";
    },

    /** 变更操作 */
    handleChange(row) {
      this.id = row.id || this.ids;
      this.open = true;
      this.title = "变更用例";
      this.operType = "change";
    },

    /** 添加用例操作 */
    handleAddCase(row) {
      this.id = row.id || this.ids;
      this.open = true;
      this.title = "添加用例";
      this.operType = "addcase";
    },

    /** 关闭操作 */
    handleClose(row) {
      this.id = row.id || this.ids;
    },

    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal
        .confirm('是否确认删除用例编号为"' + ids + '"的数据项?')
        .then(() => {
          return delTestCase(ids);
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
