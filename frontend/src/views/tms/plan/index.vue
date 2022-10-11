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
      <el-form-item label="计划名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入计划名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="负责人" prop="owner">
        <el-select
          v-model="queryParams.owner"
          style="width: 100%"
          placeholder="请选择负责人"
          clearable
        >
          <el-option
            v-for="item in owner"
            :key="item.id"
            :label="item.username"
            :value="item.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="请选择状态"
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
          v-hasPermi="['tms:plan:add']"
          >新增</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['tms:plan:edit']"
          >修改</el-button
        >
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['tms:plan:remove']"
          >删除</el-button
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
      v-loading="loading"
      :data="planList"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column
        label="计划编号"
        width="100"
        align="center"
        prop="id"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="计划名称"
        align="center"
        prop="name"
        v-if="columns[1].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="'/tms/plan-info/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.name }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="负责人"
        align="center"
        prop="owner"
        v-if="columns[2].visible"
        sortable
      >
      </el-table-column>
      <el-table-column
        label="计划描述"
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
              type="text"
              icon="Edit"
              @click="handleUpdate(scope.row)"
              v-hasPermi="['tms:plan:edit']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              type="text"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['tms:plan:remove']"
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

    <!-- 添加或修改计划对话框 -->
    <el-dialog :title="title" v-model="open" width="800px" append-to-body>
      <el-form ref="planRef" :model="form" :rules="rules" label-width="120px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="计划名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入计划名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="负责人" prop="owner">
              <el-select
                v-model="form.owner"
                style="width: 100%"
                placeholder="请选择负责人"
                clearable
              >
                <el-option
                  v-for="item in owner"
                  :key="item.id"
                  :label="item.username"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="计划描述" prop="desc">
              <el-input
                v-model="form.desc"
                type="textarea"
                placeholder="请输入计划描述"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="备注" prop="remark">
              <el-input
                v-model="form.remark"
                type="textarea"
                placeholder="请输入内容"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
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
import {
  listPlan,
  getPlan,
  delPlan,
  addPlan,
  updatePlan,
} from "@/api/tms/plan";
import { listUser } from "@/api/system/user";

export default {
  name: "Plan",
  components: {},
  data() {
    const dicts = this.useDict("tms_plan_type", "sys_normal_disable");
    const queryParams = ref({
      page: 1,
      limit: 10,
      name: undefined,
      owner: undefined,
      status: undefined,
    });
    const rules = ref({
      name: [{ required: true, message: "计划名称不能为空", trigger: "blur" }],
      owner: [
        { required: true, message: "计划负责人不能为空", trigger: "blur" },
      ],
    });
    const columns = ref([
      { key: 0, label: `计划编号`, visible: true },
      { key: 1, label: `计划名称`, visible: true },
      { key: 2, label: `计划类型`, visible: true },
      { key: 3, label: `计划描述`, visible: false },
      { key: 4, label: `备注`, visible: false },
      { key: 5, label: `状态`, visible: true },
      { key: 6, label: `创建时间`, visible: true },
    ]);

    return {
      ids: [],
      form: {},
      open: false,
      title: "",
      total: 0,
      rules: rules,
      dicts: dicts,
      single: true,
      columns: columns,
      loading: true,
      multiple: true,
      dateRange: [],
      showSearch: true,
      queryParams: queryParams,
      planList: [],
      owner: [],
    };
  },
  methods: {
    /** 表单重置 */
    reset() {
      this.form = {
        id: undefined,
        name: undefined,
        owner: undefined,
        desc: undefined,
        remark: undefined,
      };
      this.resetForm("planRef");
    },

    /** 查询列表 */
    getList() {
      this.loading = true;
      listPlan(this.addDateRange(this.queryParams, this.dateRange)).then(
        (response) => {
          this.planList = response.data;
          this.total = response.total;
          this.loading = false;
        }
      );
      listUser().then((response) => {
        this.owner = response.data;
      });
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
      this.title = "添加计划";
    },

    /** 取消按钮 */
    cancel() {
      this.open = false;
      this.reset();
    },

    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids;
      getPlan(id).then((response) => {
        this.form = response.data;
        this.open = true;
        this.title = "修改计划";
      });
    },

    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal
        .confirm('是否确认删除计划编号为"' + ids + '"的数据项?')
        .then(() => {
          return delPlan(ids);
        })
        .then(() => {
          this.getList();
          this.$modal.msgSuccess("删除成功");
        })
        .catch(() => {});
    },

    /** 提交按钮 */
    submitForm() {
      this.$refs.planRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            updatePlan(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addPlan(this.form).then((response) => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
  },
  mounted() {
    this.getList();
  },
};
</script>