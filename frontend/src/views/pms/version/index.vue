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
      <el-form-item label="版本名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入版本名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="版本状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="请选择版本状态"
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
          v-hasPermi="['pms:version:add']"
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
          v-hasPermi="['pms:version:edit']"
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
          v-hasPermi="['pms:version:remove']"
          >删除</el-button
        >
      </el-col>
      <right-toolbar
        v-model:showSearch="showSearch"
        @queryTable="getVersionList"
        :columns="columns"
      ></right-toolbar>
    </el-row>

    <!--对象列表-->
    <el-table
      v-loading="loading"
      :data="versionList"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column
        label="版本编号"
        width="100"
        align="center"
        prop="id"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="版本名称"
        align="center"
        prop="name"
        v-if="columns[1].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="'/pms/version-info/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.name }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="版本描述"
        align="center"
        prop="desc"
        v-if="columns[2].visible"
        :show-overflow-tooltip="true"
        sortable
      />
      <el-table-column
        label="状态"
        align="center"
        prop="status"
        v-if="columns[3].visible"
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
        v-if="columns[4].visible"
        sortable
        width="160"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.create_time) }}</span>
        </template>
      </el-table-column>

      <el-table-column
        label="备注"
        align="center"
        prop="remark"
        v-if="columns[5].visible"
        :show-overflow-tooltip="true"
        sortable
      />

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
              v-hasPermi="['pms:version:edit']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              type="text"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['pms:version:remove']"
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
      @pagination="getVersionList"
    />

    <!-- 添加或修改对话框 -->
    <add-version
      ref="versionRef"
      v-model="open"
      :form="form"
      :title="title"
      :rules="rules"
      :dicts="dicts"
      :visibles="visibles"
      :ownerList="ownerList"
      :parentList="parentList"
      @submitForm="submitForm"
      @cancel="cancel"
    ></add-version>
  </div>
</template>

<script>
import {
  listVersion,
  getVersion,
  delVersion,
  addVersion,
  updateVersion,
} from "@/api/pms/version";
import { listUser } from "@/api/system/user";
import AddVersion from "./components/AddVersion";

export default {
  name: "Version",
  components: { AddVersion },
  data() {
    const dicts = this.useDict("sys_normal_disable", "sys_priority_level");
    const queryParams = ref({
      page: 1,
      limit: 10,
      name: undefined,
      status: undefined,
    });
    const visibles = ref({
      name: true,
      owner: true,
      priority: true,
      parent: true,
      desc: true,
      remark: true,
    });
    const rules = ref({
      name: [{ required: true, message: "版本名称不能为空", trigger: "blur" }],
    });
    const columns = ref([
      { key: 0, label: `版本编号`, visible: true },
      { key: 1, label: `版本名称`, visible: true },
      { key: 2, label: `版本描述`, visible: false },
      { key: 3, label: `状态`, visible: true },
      { key: 4, label: `创建时间`, visible: true },
      { key: 5, label: `备注`, visible: false },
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
      visibles: visibles,
      multiple: true,
      dateRange: [],
      showSearch: true,
      queryParams: queryParams,
      labelPosition: "top",
      activeNames: "1",
      ownerList: [],
      moduleList: [],
      parentList: [],
      versionList: [],
    };
  },
  methods: {
    /** 表单重置 */
    // reset() {
    //   this.form = {
    //     id: undefined,
    //     name: undefined,
    //     type: undefined,
    //     desc: undefined,
    //     remark: undefined,
    //   };
    //   this.resetForm("versionRef");
    // },

    /** 查询列表 */
    getVersionList() {
      this.loading = true;
      listVersion(this.addDateRange(this.queryParams, this.dateRange)).then(
        (response) => {
          this.versionList = response.data;
          this.total = response.total;
          this.loading = false;
        }
      );
    },
    /** 获取负责人列表 */
    getOwnerList() {
      listUser().then((response) => {
        this.ownerList = response.data;
      });
    },

    /** 获取需求列表 */
    getParentList() {
      listVersion().then((response) => {
        this.parentList = response.data;
      });
    },

    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.page = 1;
      this.getVersionList();
    },

    /** 重置按钮操作 */
    resetQuery() {
      this.dateRange = [];
      // this.resetForm("queryRef");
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
      // this.reset();
      this.open = true;
      this.title = "添加版本";
      this.getOwnerList();
      this.getParentList();
    },

    /** 取消按钮 */
    cancel() {
      this.open = false;
      this.reset();
    },

    /** 修改按钮操作 */
    handleUpdate(row) {
      // this.reset();
      // this.getOwner();
      const id = row.id || this.ids;
      getVersion(id).then((response) => {
        this.form = response.data;
        this.open = true;
        this.title = "修改版本";
        this.getOwnerList();
        this.getParentList();
      });
    },

    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal
        .confirm('是否确认删除版本编号为"' + ids + '"的数据项?')
        .then(() => {
          return delVersion(ids);
        })
        .then(() => {
          this.getVersionList();
          this.$modal.msgSuccess("删除成功");
        })
        .catch(() => {});
    },

    /** 提交按钮 */
    submitForm() {
      this.$refs.versionRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            updateVersion(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getVersionList();
            });
          } else {
            this.form.product = this.$route.params.id;
            addVersion(this.form).then((response) => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getVersionList();
            });
          }
        }
      });
    },
  },
  mounted() {
    this.form.product = this.$route.params.id;
    this.getOwnerList();
    this.getVersionList();
  },
};
</script>