<template>
  <div>
    <el-row :gutter="20">
      <!-- 部门搜索 -->
      <el-col :span="4" :xs="24">
        <div class="head-container">
          <el-input
            v-model="deptName"
            placeholder="请输入部门名称"
            clearable
            prefix-icon="Search"
            style="margin-bottom: 20px"
          />
        </div>
        <div class="head-container">
          <el-tree
            :data="deptOptions"
            :props="{ label: 'label', children: 'children' }"
            :expand-on-click-node="false"
            :filter-node-method="filterNode"
            ref="deptTreeRef"
            highlight-current
            default-expand-all
            @node-click="handleNodeClick"
          />
        </div>
      </el-col>
      <el-col :span="20" :xs="24">
        <!-- 对象搜索 -->
        <el-form
          :model="queryParams"
          ref="queryRef"
          :inline="true"
          v-show="showSearch"
          label-width="68px"
        >
          <el-form-item label="用户名称" prop="username">
            <el-input
              v-model="queryParams.username"
              placeholder="请输入用户名称"
              clearable
              style="width: 240px"
              @keyup.enter="handleQuery"
            />
          </el-form-item>
          <el-form-item label="手机号码" prop="mobile">
            <el-input
              v-model="queryParams.mobile"
              placeholder="请输入手机号码"
              clearable
              style="width: 240px"
              @keyup.enter="handleQuery"
            />
          </el-form-item>
          <el-form-item label="状态" prop="status">
            <el-select
              v-model="queryParams.status"
              placeholder="用户状态"
              clearable
              style="width: 240px"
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
        <!-- 对象操作 -->
        <el-row :gutter="10" class="mb8">
          <el-col :span="1.5">
            <el-button
              type="primary"
              plain
              icon="Plus"
              @click="handleAdd"
              v-hasPermi="['system:user:add']"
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
              v-hasPermi="['system:user:edit']"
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
              v-hasPermi="['system:user:remove']"
              >删除</el-button
            >
          </el-col>
          <el-col :span="1.5">
            <el-button
              type="info"
              plain
              icon="Upload"
              @click="handleImport"
              v-hasPermi="['system:user:import']"
              >导入</el-button
            >
          </el-col>
          <el-col :span="1.5">
            <el-button
              type="warning"
              plain
              icon="Download"
              @click="handleExport"
              v-hasPermi="['system:user:export']"
              >导出</el-button
            >
          </el-col>
          <right-toolbar
            v-model:showSearch="showSearch"
            @queryTable="getList"
            :columns="columns"
          ></right-toolbar>
        </el-row>

        <!-- 对象列表 -->
        <el-table
          v-loading="loading"
          row-key="id"
          :data="userList"
          @selection-change="handleSelectionChange"
        >
          <el-table-column
            type="selection"
            width="50"
            align="center"
            reserve-selection
          />
          <el-table-column
            label="用户编号"
            align="center"
            key="id"
            prop="id"
            v-if="columns[0].visible"
          />
          <el-table-column
            label="用户名称"
            align="center"
            key="username"
            prop="username"
            v-if="columns[1].visible"
            :show-overflow-tooltip="true"
          />
          <el-table-column
            label="用户昵称"
            align="center"
            key="name"
            prop="name"
            v-if="columns[2].visible"
            :show-overflow-tooltip="true"
          />
          <el-table-column
            label="部门"
            align="center"
            key="deptName"
            prop="dept.name"
            v-if="columns[3].visible"
            :show-overflow-tooltip="true"
          />
          <el-table-column
            label="手机号码"
            align="center"
            key="mobile"
            prop="mobile"
            v-if="columns[4].visible"
            width="120"
          />
          <el-table-column
            label="状态"
            align="center"
            key="status"
            v-if="columns[5].visible"
          >
            <template #default="scope">
              <el-switch
                v-model="scope.row.status"
                active-value="0"
                inactive-value="1"
                @change="handleStatusChange(scope.row)"
              ></el-switch>
            </template>
          </el-table-column>
          <el-table-column
            label="创建时间"
            align="center"
            prop="createTime"
            v-if="columns[6].visible"
            width="160"
          >
            <template #default="scope">
              <span>{{ parseTime(scope.row.createTime) }}</span>
            </template>
          </el-table-column>
          <el-table-column
            label="操作"
            align="center"
            width="150"
            class-name="small-padding fixed-width"
          >
            <template #default="scope">
              <el-tooltip
                content="修改"
                placement="top"
                v-if="scope.row.id !== 1"
              >
                <el-button
                  type="text"
                  icon="Edit"
                  @click="handleUpdate(scope.row)"
                  v-hasPermi="['system:user:edit']"
                ></el-button>
              </el-tooltip>
              <el-tooltip
                content="删除"
                placement="top"
                v-if="scope.row.id !== 1"
              >
                <el-button
                  type="text"
                  icon="Delete"
                  @click="handleDelete(scope.row)"
                  v-hasPermi="['system:user:remove']"
                ></el-button>
              </el-tooltip>
              <el-tooltip
                content="重置密码"
                placement="top"
                v-if="scope.row.id !== 1"
              >
                <el-button
                  type="text"
                  icon="Key"
                  @click="handleResetPwd(scope.row)"
                  v-hasPermi="['system:user:resetPwd']"
                ></el-button>
              </el-tooltip>
              <el-tooltip
                content="分配角色"
                placement="top"
                v-if="scope.row.id !== 1"
              >
                <el-button
                  type="text"
                  icon="CircleCheck"
                  @click="handleAuthRole(scope.row)"
                  v-hasPermi="['system:user:edit']"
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
      </el-col>
    </el-row>
  </div>
</template>
<script setup name="User">
  import { getToken, tokenKey } from "@/utils/auth";
  import { treeselect } from "@/api/system/dept";
  import { listRole } from "@/api/system/role";
  import { listPost } from "@/api/system/post";
  import {
    changeUserStatus,
    listUser,
    resetUserPwd,
    delUser,
    getUser,
    updateUser,
    addUser,
  } from "@/api/system/user";
  
  const router = useRouter();
  const { proxy } = getCurrentInstance();
  const { sys_normal_disable, sys_user_sex } = proxy.useDict(
    "sys_normal_disable",
    "sys_user_sex"
  );
  
  const userList = ref([]);
  const open = ref(false);
  const loading = ref(true);
  const showSearch = ref(true);
  const ids = ref([]);
  const single = ref(true);
  const multiple = ref(true);
  const total = ref(0);
  const title = ref("");
  const dateRange = ref([]);
  const deptName = ref("");
  const deptOptions = ref(undefined);
  const initPassword = ref(undefined);
  const postOptions = ref([]);
  const roleOptions = ref([]);
  /*** 用户导入参数 */
  const upload = reactive({
    // 是否显示弹出层（用户导入）
    open: false,
    // 弹出层标题（用户导入）
    title: "",
    // 是否禁用上传
    isUploading: false,
    // 是否更新已经存在的用户数据
    updateSupport: 0,
    // 设置上传的请求头部
    headers: { Authorization: "Bearer " + getToken(tokenKey.access) },
    // 上传的地址
    url: import.meta.env.VITE_APP_BASE_API + "/system/user/importData",
  });
  // 列显隐信息
  const columns = ref([
    { key: 0, label: `用户编号`, visible: true },
    { key: 1, label: `用户名称`, visible: true },
    { key: 2, label: `用户昵称`, visible: true },
    { key: 3, label: `部门`, visible: true },
    { key: 4, label: `手机号码`, visible: true },
    { key: 5, label: `状态`, visible: true },
    { key: 6, label: `创建时间`, visible: true },
  ]);
  
  const data = reactive({
    form: {},
    queryParams: {
      page: 1,
      limit: 10,
      username: undefined,
      mobile: undefined,
      status: undefined,
      dept: undefined,
    },
    rules: {
      username: [
        { required: true, message: "用户名称不能为空", trigger: "blur" },
        {
          min: 2,
          max: 20,
          message: "用户名称长度必须介于 2 和 20 之间",
          trigger: "blur",
        },
      ],
      name: [{ required: true, message: "用户昵称不能为空", trigger: "blur" }],
      dept: [{ required: true, message: "用户部门不能为空", trigger: "blur" }],
      password: [
        { required: true, message: "用户密码不能为空", trigger: "blur" },
        {
          min: 5,
          max: 20,
          message: "用户密码长度必须介于 5 和 20 之间",
          trigger: "blur",
        },
      ],
      email: [
        {
          type: "email",
          message: "请输入正确的邮箱地址",
          trigger: ["blur", "change"],
        },
      ],
      mobile: [
        {
          pattern: /^1[3|4|5|6|7|8|9][0-9]\d{8}$/,
          message: "请输入正确的手机号码",
          trigger: "blur",
        },
      ],
    },
  });
  
  const { queryParams, form, rules } = toRefs(data);
  
  /** 查询所有可用角色 **/
  function getRoles() {
    return listRole().then((response) => {
      roleOptions.value = response.data.rows;
      return response;
    });
  }
  
  /** 查询所有可用岗位 **/
  function getPosts() {
    return listPost().then((response) => {
      postOptions.value = response.data.rows;
      return response;
    });
  }
  
  /** 通过条件过滤节点  */
  const filterNode = (value, data) => {
    if (!value) return true;
    return data.label.indexOf(value) !== -1;
  };
  /** 根据名称筛选部门树 */
  watch(deptName, (val) => {
    proxy.$refs["deptTreeRef"].filter(val);
  });
  /** 查询部门下拉树结构 */
  function getTreeselect() {
    treeselect().then((response) => {
      deptOptions.value = response.data;
    });
  }
  /** 查询用户列表 */
  function getList() {
    loading.value = true;
    listUser(proxy.addDateRange(queryParams.value, dateRange.value)).then(
      (response) => {
        loading.value = false;
        userList.value = response.data.rows;
        total.value = response.data.total;
      }
    );
  }
  /** 节点单击事件 */
  function handleNodeClick(data) {
    queryParams.value.dept = data.id;
    handleQuery();
  }
  /** 搜索按钮操作 */
  function handleQuery() {
    queryParams.value.page = 1;
    getList();
  }
  /** 重置按钮操作 */
  function resetQuery() {
    dateRange.value = [];
    proxy.resetForm("queryRef");
    handleQuery();
  }
  /** 删除按钮操作 */
  function handleDelete(row) {
    const userIds = row.id || ids.value;
    proxy.$modal
      .confirm('是否确认删除用户编号为"' + userIds + '"的数据项？')
      .then(function () {
        return delUser(userIds);
      })
      .then(() => {
        getList();
        proxy.$modal.msgSuccess("删除成功");
      })
      .catch(() => {});
  }
  /** 导出按钮操作 */
  function handleExport() {
    proxy.download(
      "system/user/export",
      {
        ids,
      },
      `user_${new Date().getTime()}.xlsx`
    );
  }
  /** 用户状态修改  */
  function handleStatusChange(row) {
    let text = row.status === "0" ? "启用" : "停用";
    proxy.$modal
      .confirm('确认要"' + text + '""' + row.username + '"用户吗?')
      .then(function () {
        return changeUserStatus(row.id, row.status);
      })
      .then(() => {
        proxy.$modal.msgSuccess(text + "成功");
      })
      .catch(function () {
        row.status = row.status === "0" ? "1" : "0";
      });
  }
  /** 更多操作 */
  function handleCommand(command, row) {
    switch (command) {
      case "handleResetPwd":
        handleResetPwd(row);
        break;
      case "handleAuthRole":
        handleAuthRole(row);
        break;
      default:
        break;
    }
  }
  /** 跳转角色分配 */
  function handleAuthRole(row) {
    const id = row.id;
    router.push("/system/user-auth/role/" + id);
  }
  /** 重置密码按钮操作 */
  function handleResetPwd(row) {
    proxy
      .$prompt('请输入"' + row.username + '"的新密码', "提示", {
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        closeOnClickModal: false,
        inputPattern: /^.{5,20}$/,
        inputErrorMessage: "用户密码长度必须介于 5 和 20 之间",
      })
      .then(({ value }) => {
        row.password = value;
        resetUserPwd(row).then((response) => {
          proxy.$modal.msgSuccess("修改成功，新密码是：" + value);
        });
      })
      .catch(() => {});
  }
  /** 选择条数  */
  function handleSelectionChange(selection) {
    ids.value = selection.map((item) => item.id);
    single.value = selection.length != 1;
    multiple.value = !selection.length;
  }
  /** 导入按钮操作 */
  function handleImport() {
    upload.title = "用户导入";
    upload.open = true;
  }
  /** 下载模板操作 */
  function importTemplate() {
    proxy.download(
      "system/user/importTemplate",
      {},
      `user_template_${new Date().getTime()}.xlsx`
    );
  }
  /**文件上传中处理 */
  const handleFileUploadProgress = (event, file, fileList) => {
    upload.isUploading = true;
  };
  /** 文件上传成功处理 */
  const handleFileSuccess = (response, file, fileList) => {
    upload.open = false;
    upload.isUploading = false;
    proxy.$refs["uploadRef"].handleRemove(file);
    proxy.$alert(
      "<div style='overflow: auto;overflow-x: hidden;max-height: 70vh;padding: 10px 20px 0;'>" +
        response.msg +
        "</div>",
      "导入结果",
      { dangerouslyUseHTMLString: true }
    );
    getList();
  };
  /** 提交上传文件 */
  function submitFileForm() {
    proxy.$refs["uploadRef"].submit();
  }
  /** 初始化部门数据 */
  function initTreeData() {
    // 判断部门的数据是否存在，存在不获取，不存在则获取
    if (deptOptions.value === undefined) {
      treeselect().then((response) => {
        deptOptions.value = response.data;
      });
    }
  }
  /** 重置操作表单 */
  function reset() {
    form.value = {
      id: undefined,
      dept: undefined,
      username: undefined,
      name: undefined,
      password: undefined,
      mobile: undefined,
      email: undefined,
      gender: undefined,
      status: "0",
      remark: undefined,
      post: [],
      role: [],
    };
    proxy.resetForm("userRef");
  }
  /** 取消按钮 */
  function cancel() {
    open.value = false;
    reset();
  }
  /** 新增按钮操作 */
  function handleAdd() {
    reset();
    initTreeData();
    getUser().then((response) => {
      getRoles();
      getPosts();
      open.value = true;
      title.value = "添加用户";
      form.value.password = initPassword.value;
    });
  }
  /** 修改按钮操作 */
  function handleUpdate(row) {
    reset();
    initTreeData();
    const id = row.id || ids.value;
    getUser(id).then((response) => {
      form.value = response.data;
      getRoles();
      getPosts();
      form.value.post = response.data.post;
      form.value.role = response.data.role;
      open.value = true;
      title.value = "修改用户";
      form.password = "";
    });
  }
  /** 提交按钮 */
  function submitForm() {
    proxy.$refs["userRef"].validate((valid) => {
      if (valid) {
        if (form.value.id != undefined) {
          updateUser(form.value.id, form.value).then((response) => {
            proxy.$modal.msgSuccess("修改成功");
            open.value = false;
            getList();
          });
        } else {
          addUser(form.value).then((response) => {
            proxy.$modal.msgSuccess("新增成功");
            open.value = false;
            getList();
          });
        }
      }
    });
  }
  
  getTreeselect();
  getList();
  </script>