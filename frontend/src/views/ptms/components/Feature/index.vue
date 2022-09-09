<template>
  <div>
    <!--对象搜索树型列表-->
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="特性名称" prop="name">
        <el-input v-model="queryParams.name" placeholder="请输入特性名称" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="特性状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择特性状态" clearable>
          <el-option v-for="dict in sys_normal_disable" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item>
      <el-form-item label="创建时间" style="width: 308px">
        <el-date-picker v-model="dateRange" value-format="YYYY-MM-DD" type="daterange" range-separator="-"
          start-placeholder="开始日期" end-placeholder="结束日期"></el-date-picker>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!--对象操作-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['ptms:feature:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleUpdate"
          v-hasPermi="['ptms:feature:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['ptms:feature:remove']">删除</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns"></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table v-loading="loading" :data="featureList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="特性编号" width="100" align="center" prop="id" v-if="columns[0].visible" sortable />
      <el-table-column label="特性名称" align="center" prop="name" v-if="columns[1].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="特性描述" align="center" prop="desc" v-if="columns[2].visible" :show-overflow-tooltip="true"
        sortable />
      <el-table-column label="状态" align="center" prop="status" v-if="columns[3].visible" sortable>
        <template #default="scope">
          <dict-tag :options="sys_normal_disable" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="创建时间" align="center" prop="createTime" v-if="columns[4].visible" sortable width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
        </template>
      </el-table-column>

      <el-table-column label="备注" align="center" prop="remark" v-if="columns[5].visible" :show-overflow-tooltip="true"
        sortable />

      <el-table-column label="操作" align="center" width="200" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-tooltip content="修改" placement="top">
            <el-button type="text" icon="Edit" @click="handleUpdate(scope.row)" v-hasPermi="['ptms:feature:edit']">
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button type="text" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['ptms:feature:remove']">
            </el-button>
          </el-tooltip>
        </template>
      </el-table-column>
    </el-table>

    <!--列表分页-->
    <pagination v-show="total > 0" :total="total" v-model:page="queryParams.page" v-model:limit="queryParams.limit"
      @pagination="getList" />

    <!-- 添加或修改特性对话框 -->
    <el-dialog :title="title" v-model="open" width="800px" append-to-body>
      <el-form ref="featureRef" :model="form" :rules="rules" label-width="120px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="所属产品" prop="product">
              <el-select v-model="form.product" placeholder="请选择所属产品" clearable>
                <el-option v-for="item in product" :key="item.id" :label="item.name" :value="item.id" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="责任人" prop="users">
              <el-select v-model="form.users" placeholder="请选择责任人" clearable>
                <el-option v-for="item in users" :key="item.id" :label="item.username" :value="item.username" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="优先级" prop="type">
              <el-select v-model="form.type" placeholder="请选择优先级" clearable>
                <el-option v-for="dict in sys_priority_level" :key="dict.value" :label="dict.label"
                  :value="dict.value" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-form-item label="描述" prop="desc">
          <el-input v-model="form.desc" type="textarea" placeholder="请输入描述"></el-input>
        </el-form-item>

        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script>
import { listFeature, getFeature, delFeature, addFeature, updateFeature } from "@/api/ptms/feature";
import { listProduct } from "@/api/ptms/product";
import { listUser } from "@/api/system/user";

export default {
  name: "Feature",
  components: {},
  data() {
    const { sys_normal_disable, sys_priority_level } = this.useDict(
      "sys_normal_disable",
      "sys_priority_level"
    );
    return {
      form: {},
      open: false,
      title: "",
      loading: false,
      showSearch: true,
      single: true,
      multiple: true,
      total: 0,
      ids: [],
      dateRange: [],
      queryParams: {
        page: 1,
        limit: 10,
        name: undefined,
        status: undefined,
      },
      rules: {
        name: [{ required: true, message: "特性名称不能为空", trigger: "blur" }],
        product: [{ required: true, message: "所属产品不能为空", trigger: "blur" }],
      },
      columns: [
        { key: 0, label: `特性编号`, visible: true },
        { key: 1, label: `特性名称`, visible: true },
        { key: 2, label: `特性描述`, visible: false },
        { key: 3, label: `状态`, visible: true },
        { key: 4, label: `创建时间`, visible: true },
        { key: 5, label: `备注`, visible: false },
      ],
      featureList: [],
      product: [],
      users: [],
      sys_priority_level: sys_priority_level,
      sys_normal_disable: sys_normal_disable,
    };
  },
  watch: {},
  created() {
    this.getList();
  },
  mounted() { },
  destroyed() { },
  methods: {
    /** 查询列表 */
    getList() {
      this.loading = true;
      listFeature(this.addDateRange(this.queryParams, this.dateRange)).then(
        (response) => {
          this.featureList = response.data.rows;
          this.total = response.data.total;
          this.loading = false;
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
      handleQuery();
    },

    /** 多选框选中数据 */
    handleSelectionChange(selection) {
      this.ids = selection.map((item) => item.id);
      this.single = selection.length != 1;
      this.multiple = !selection.length;
    },

    /** 更多操作触发 */
    handleCommand(command, row) {
      switch (command) {
        case "handleAdd":
          handleAdd(row);
          break;
        case "handleUpdate":
          handleUpdate(row);
          break;
        case "handleDelete":
          handleDelete(row);
          break;
        default:
          break;
      }
    },

    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加特性";
      listProduct().then(
        (response) => {
          this.product = response.data.rows;
        }
      );
      listUser().then(
        (response) => {
          this.users = response.data.rows;
        }
      );
    },

    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || ids.value;
      getFeature(id).then((response) => {
        this.form = response.data;
        this.open = true;
        this.title = "修改特性";
      });
    },

    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal
        .confirm('是否确认删除定时特性编号为"' + ids + '"的数据项?')
        .then(function () {
          return delFeature(ids);
        })
        .then(() => {
          this.getList();
          this.$modal.msgSuccess("删除成功");
        })
        .catch(() => { });
    },

    /** 提交按钮 */
    submitForm() {
      this.$refs["featureRef"].validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            updateFeature(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addFeature(this.form).then((response) => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },

    /** 取消按钮 */
    cancel() {
      this.open = false;
      this.reset();
    },

    /** 表单重置 */
    reset() {
      this.form = {
        id: undefined,
        name: undefined,
        type: undefined,
        desc: undefined,
        remark: undefined,
      };
      this.resetForm("featureRef");
    },
  },
};
</script>