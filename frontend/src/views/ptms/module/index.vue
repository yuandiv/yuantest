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
      <el-form-item label="模块名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入模块名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="模块状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="请选择模块状态"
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
          v-hasPermi="['ptms:module:add']"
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
          v-hasPermi="['ptms:module:edit']"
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
          v-hasPermi="['ptms:module:remove']"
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
      :data="moduleList"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column
        label="模块编号"
        width="100"
        align="center"
        prop="id"
        v-if="columns[0].visible"
        sortable
      />
      <el-table-column
        label="模块名称"
        align="center"
        prop="name"
        v-if="columns[1].visible"
        :show-overflow-tooltip="true"
        sortable
      >
        <template #default="scope">
          <router-link
            :to="'/ptms/module-info/index/' + scope.row.id"
            class="link-type"
          >
            <span>{{ scope.row.name }}</span>
          </router-link>
        </template>
      </el-table-column>
      <el-table-column
        label="模块描述"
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
        prop="createTime"
        v-if="columns[4].visible"
        sortable
        width="160"
      >
        <template #default="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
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
              v-hasPermi="['ptms:module:edit']"
            >
            </el-button>
          </el-tooltip>
          <el-tooltip content="删除" placement="top">
            <el-button
              type="text"
              icon="Delete"
              @click="handleDelete(scope.row)"
              v-hasPermi="['ptms:module:remove']"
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
    <el-dialog :title="title" v-model="open" width="800px" append-to-body>
      <el-form
        ref="moduleRef"
        :model="form"
        :rules="rules"
        :label-position="labelPosition"
        size="default"
        label-width="120px"
      >
        <el-collapse v-model="activeNames" accordion>
          <el-collapse-item title="基础信息" name="1">
            <el-row>
              <el-col :span="11">
                <el-form-item label="名称" prop="name">
                  <el-input v-model="form.name" placeholder="请输入名称" />
                </el-form-item>
              </el-col>
              <el-col :span="2" class="text-center">
                <span class="text-gray-500" />
              </el-col>
              <el-col :span="11">
                <el-form-item label="负责人" prop="owner">
                  <el-select
                    v-model="form.owner"
                    style="width: 100%"
                    placeholder="请选择负责人"
                    clearable
                  >
                    <el-option
                      v-for="item in ownerList"
                      :key="item.id"
                      :label="item.username"
                      :value="item.id"
                    />
                  </el-select>
                </el-form-item>
              </el-col>
            </el-row>
            <el-row>
              <el-col :span="11">
                <el-form-item label="优先级" prop="priority">
                  <el-select
                    v-model="form.priority"
                    style="width: 100%"
                    placeholder="请选择优先级"
                    clearable
                  >
                    <el-option
                      v-for="dict in dicts['sys_priority_level']"
                      :key="dict.value"
                      :label="dict.label"
                      :value="dict.value"
                    />
                  </el-select>
                </el-form-item>
              </el-col>
              <el-col :span="2" class="text-center">
                <span class="text-gray-500" />
              </el-col>
              <el-col :span="11">
                <el-form-item label="父模块" prop="parent">
                  <el-select
                    v-model="form.parent"
                    style="width: 100%"
                    placeholder="请选择父模块"
                    clearable
                  >
                    <el-option
                      v-for="k in moduleList"
                      :key="k.id"
                      :label="k.name"
                      :value="k.id"
                    />
                  </el-select>
                </el-form-item>
              </el-col>
            </el-row>
            <el-row>
              <el-col :span="24">
                <el-form-item label="描述" prop="desc">
                  <el-input
                    v-model="form.desc"
                    type="textarea"
                    placeholder="请输入描述"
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
          </el-collapse-item>
          <el-collapse-item title="关联信息" name="2">
            <el-row>
              <el-col :span="11">
                <el-form-item label="关联版本" prop="version">
                  <el-select
                    v-model="form.product"
                    style="width: 100%"
                    placeholder="请选择所属产品"
                    clearable
                  >
                    <el-option
                      v-for="item in product"
                      :key="item.id"
                      :label="item.name"
                      :value="item.id"
                    />
                  </el-select>
                </el-form-item>
              </el-col>
              <el-col :span="2" class="text-center">
                <span class="text-gray-500" />
              </el-col>
              <el-col :span="11">
                <el-form-item label="关联迭代" prop="interate">
                  <el-select
                    v-model="form.product"
                    style="width: 100%"
                    placeholder="请选择所属产品"
                    clearable
                  >
                    <el-option
                      v-for="item in product"
                      :key="item.id"
                      :label="item.name"
                      :value="item.id"
                    />
                  </el-select>
                </el-form-item>
              </el-col>
            </el-row>
            <el-row>
              <el-col :span="11">
                <el-form-item label="关联用例" prop="testcases">
                  <el-select
                    v-model="form.product"
                    style="width: 100%"
                    placeholder="请选择所属产品"
                    clearable
                  >
                    <el-option
                      v-for="item in product"
                      :key="item.id"
                      :label="item.name"
                      :value="item.id"
                    />
                  </el-select>
                </el-form-item>
              </el-col>
              <el-col :span="2" class="text-center">
                <span class="text-gray-500" />
              </el-col>
              <el-col :span="11">
                <el-form-item label="关联需求" prop="requirement">
                  <el-select
                    v-model="form.product"
                    style="width: 100%"
                    placeholder="请选择所属产品"
                    clearable
                  >
                    <el-option
                      v-for="item in product"
                      :key="item.id"
                      :label="item.name"
                      :value="item.id"
                    />
                  </el-select>
                </el-form-item>
              </el-col>
            </el-row>
          </el-collapse-item>
        </el-collapse>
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
  listModule,
  getModule,
  delModule,
  addModule,
  updateModule,
} from "@/api/ptms/module";
import { listUser } from "@/api/system/user";
import { listVersion } from "@/api/ptms/version";
import { listIterate } from "@/api/ptms/iterate";
import { listRequirement } from "@/api/ptms/requirement";

export default {
  name: "Module",
  components: {},
  data() {
    const dicts = this.useDict("sys_normal_disable", "sys_priority_level");
    const queryParams = ref({
      page: 1,
      limit: 10,
      name: undefined,
      status: undefined,
    });
    const rules = ref({
      name: [{ required: true, message: "模块名称不能为空", trigger: "blur" }],
    });
    const columns = ref([
      { key: 0, label: `模块编号`, visible: true },
      { key: 1, label: `模块名称`, visible: true },
      { key: 2, label: `模块描述`, visible: false },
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
      multiple: true,
      dateRange: [],
      showSearch: true,
      queryParams: queryParams,
      labelPosition: "top",
      activeNames: "1",
      ownerList: [],
      moduleList: [],
      versionList: [],
      iterateList: [],
      testcaseList: [],
      requirementList: [],
    };
  },
  methods: {
    /** 表单重置 */
    reset() {
      this.form = {
        id: undefined,
        name: undefined,
        type: undefined,
        desc: undefined,
        remark: undefined,
      };
      this.resetForm("moduleRef");
    },

    /** 查询列表 */
    getList() {
      this.loading = true;
      listModule(this.addDateRange(this.queryParams, this.dateRange)).then(
        (response) => {
          this.moduleList = response.data.rows;
          this.total = response.data.total;
          this.loading = false;
        }
      );
    },
    /** 获取用户列表 */
    getOwner() {
      listUser().then((response) => {
        this.owner = response.data.rows;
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
      this.title = "添加模块";
      this.getOwner();
      listModule().then((response) => {
        this.moduleList = response.data.rows;
      });
    },

    /** 取消按钮 */
    cancel() {
      this.open = false;
      this.reset();
    },

    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      this.getOwner();
      const id = row.id || this.ids;
      getModule(id).then((response) => {
        this.form = response.data;
        this.open = true;
        this.title = "修改模块";
      });
    },

    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal
        .confirm('是否确认删除模块编号为"' + ids + '"的数据项?')
        .then(() => {
          return delModule(ids);
        })
        .then(() => {
          this.getList();
          this.$modal.msgSuccess("删除成功");
        })
        .catch(() => {});
    },

    /** 提交按钮 */
    submitForm() {
      this.$refs.moduleRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            updateModule(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            this.form.product = this.$route.params.id;
            addModule(this.form).then((response) => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },

    /** 获取负责人列表 */
    getOwnerList() {
      listUser().then((response) => {
        this.ownerList = response.data.rows;
      });
    },

    /** 获取需求列表 */
    getRequirementList() {
      listRequirement().then((response) => {
        this.requirementList = response.data.rows;
      });
    },

    /** 获取模块列表 */
    getModuleList() {
      listModule().then((response) => {
        this.moduleList = response.data.rows;
      });
    },

    /** 获取版本列表 */
    getVersionList() {
      listVersion().then((response) => {
        this.versionList = response.data.rows;
      });
    },

    /** 获取迭代列表 */
    getIterateList() {
      listIterate().then((response) => {
        this.iterateList = response.data.rows;
      });
    },
  },

  mounted() {
    this.getOwnerList()
    this.getList();
  },
};
</script>