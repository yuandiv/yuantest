<template>
  <splitpanes class="default-theme">
    <pane size="20" min-size="20">
      <el-card show="always">
        <template #header>
          <div>
            <span>功能模块</span>
            <svg-icon
              icon-class="sort"
              @click="handleSortModule"
              class="handle-module"
            />
            <svg-icon
              icon-class="add"
              @click="handleAddModule"
              class="handle-module"
            />
          </div>
        </template>
        <div title="" class="tree-container">
          <el-tree
            :data="moduleOptions"
            node-key="id"
            :props="{ value: 'id', label: 'label', children: 'children' }"
            :filter-node-method="filterNode"
            ref="moduleTreeRef"
            highlight-current
            accordion
            empty-text="加载中，请稍候"
            @node-click="handleNodeClick"
            @node-contextmenu="folderOptions"
          >
            <template #default="scope">
              <div class="custom-node">
                <svg-icon icon-class="folder" />
                <span>{{ scope.node.label }}</span>
              </div>
            </template>
          </el-tree>
        </div>
      </el-card>
    </pane>
    <pane min-size="40">
      <el-card shaow="always">
        <el-container>
          <el-header height="30px">
            <el-row :gutter="10" class="mb8">
              <el-col :span="1.5">
                <el-button
                  type="primary"
                  plain
                  icon="Plus"
                  @click="handleAdd"
                  v-hasPermi="['ptms:testcase:add']"
                  >新增用例
                </el-button>
              </el-col>
              <right-toolbar
                v-model:showSearch="showSearch"
                @queryTable="getList"
                :columns="columns"
              ></right-toolbar>
            </el-row>
          </el-header>
          <el-main>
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

              <el-form-item label="负责人" prop="owner">
                <el-input
                  v-model="queryParams.owner"
                  placeholder="请输入用例类型"
                  clearable
                  @keyup.enter="handleQuery"
                />
              </el-form-item>
              <el-form-item label="用例状态" prop="status">
                <el-select
                  v-model="queryParams.status"
                  placeholder="请选择用例状态"
                  clearable
                >
                  <el-option
                    v-for="dict in sys_normal_disable"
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
            <el-table
              v-loading="loading"
              :data="testcaseList"
              @selection-change="handleSelectionChange"
            >
              <el-table-column type="selection" width="55" align="center" />
              <el-table-column
                label="用例编号"
                width="100"
                align="center"
                prop="number"
                v-if="columns[0].visible"
                sortable
              />
              <el-table-column
                label="用例名称"
                align="center"
                prop="name"
                v-if="columns[1].visible"
                :show-overflow-tooltip="true"
                sortable
              />
              <el-table-column
                label="用例类型"
                align="center"
                prop="type"
                v-if="columns[2].visible"
                sortable
              >
                <template #default="scope">
                  <dict-tag
                    :options="ptms_testcase_type"
                    :value="scope.row.type"
                  />
                </template>
              </el-table-column>

              <el-table-column
                label="用例描述"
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
                    :options="sys_normal_disable"
                    :value="scope.row.status"
                  />
                </template>
              </el-table-column>
              <el-table-column
                label="创建时间"
                align="center"
                prop="createTime"
                v-if="columns[6].visible"
                sortable
                width="160"
              >
                <template #default="scope">
                  <span>{{ parseTime(scope.row.createTime) }}</span>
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
                      v-hasPermi="['ptms:testcase:edit']"
                    ></el-button>
                  </el-tooltip>
                  <el-tooltip content="删除" placement="top">
                    <el-button
                      type="text"
                      icon="Delete"
                      @click="handleDelete(scope.row)"
                      v-hasPermi="['ptms:testcase:remove']"
                    ></el-button>
                  </el-tooltip>
                </template>
              </el-table-column>
            </el-table>
            <pagination
              v-show="total > 0"
              :total="total"
              v-model:page="queryParams.page"
              v-model:limit="queryParams.limit"
              @pagination="getList"
            />
          </el-main>
        </el-container>
      </el-card>
    </pane>

    <!-- 添加或修改对话框 -->
    <add-test-case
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
    ></add-test-case>
  </splitpanes>


</template>

<script>
import {
  listTestCase,
  getTestCase,
  delTestCase,
  addTestCase,
  updateTestCase,
} from "@/api/ptms/testcase";
import { listUser } from "@/api/system/user";
import { treeselect as getModuleTree } from "@/api/ptms/module";
import { Splitpanes, Pane } from "splitpanes";
import "splitpanes/dist/splitpanes.css";
import AddTestCase from "../components/AddTestCase"

export default {
  name: "TestCases",
  components: { Splitpanes, Pane, AddTestCase },
  data() {
    const dicts = this.useDict("ptms_testcase_type", "sys_normal_disable");
    const queryParams = ref({
      page: 1,
      limit: 10,
      name: undefined,
      number: undefined,
      module: undefined,
      status: undefined,
    });
    const rules = ref({
      number: [
        { required: true, message: "用例编号不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "用例名称不能为空", trigger: "blur" }],
      type: [{ required: true, message: "用例类型不能为空", trigger: "blur" }],
    });
    const columns = ref([
      { key: 0, label: `用例编号`, visible: true },
      { key: 1, label: `用例名称`, visible: true },
      { key: 2, label: `用例类型`, visible: true },
      { key: 3, label: `用例描述`, visible: false },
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
      showSearch: false,
      queryParams: queryParams,
      testcaseList: [],
      owner: [],
      moduleOptions: {},
    };
  },
  methods: {
    /** 表单重置 */
    reset() {
      this.form = {
        id: undefined,
        number: undefined,
        name: undefined,
        type: undefined,
        desc: undefined,
        remark: undefined,
      };
      this.resetForm("testcaseRef");
    },

    /** 查询列表 */
    getList() {
      this.loading = true;
      listTestCase(this.addDateRange(this.queryParams, this.dateRange)).then(
        (response) => {
          this.testcaseList = response.data.rows;
          this.total = response.data.total;
          this.loading = false;
        }
      );
    },

    /**获取树节点信息 */
    getTreeNodes() {
      getModuleTree().then((response) => {
        this.moduleOptions = response.data;
        console.log("00000");
      });
    },

    /** 树节点单击事件 */
    handleNodeClick(data) {
      this.queryParams.module = data.id;
      this.handleQuery();
    },

    /** 通过条件过滤节点  */
    filterNode(value, data) {
      if (!value) return true;
      return data.label.indexOf(value) !== -1;
    },

    folderOptions(event, data, node, tree) {
      console.log(data);
      console.log(node);
      console.log(tree);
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

    /**添加模块 */
    handleAddModule() {
      console.log("点击");
    },

    /** 新增按钮操作 */
    handleAdd() {
      console.log("handleAdd")
      this.reset();
      this.open = true;
      this.title = "添加用例";
      listUser().then((response) => {
        this.owner = response.data.rows;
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
      const id = row.id || this.ids;
      getTestCase(id).then((response) => {
        this.form = response.data;
        this.open = true;
        this.title = "修改用例";
      });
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

    /** 提交按钮 */
    submitForm() {
      this.$refs.testcaseRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            updateTestCase(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addTestCase(this.form).then((response) => {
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
    console.log("00000");
    this.getTreeNodes();
    this.getList();
  },
};
</script>

<style lang='scss' scoped>
.handle-module {
  float: right;
  &:hover {
    color: #409eff;
  }
}
</style>