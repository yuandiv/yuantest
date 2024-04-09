<template>
  <!-- 授权用户 -->
  <el-dialog
    title="选择角色"
    v-model="visible"
    width="800px"
    top="5vh"
    append-to-body
  >
    <el-form :model="queryParams" ref="queryRef" :inline="true">
      <el-form-item label="角色名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入角色名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="权限字符" prop="key">
        <el-input
          v-model="queryParams.key"
          placeholder="请输入权限字符"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery"
          >搜索</el-button
        >
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>
    <el-row>
      <el-table
        @row-click="clickRow"
        ref="refTable"
        :data="roleList"
        @selection-change="handleSelectionChange"
        height="260px"
      >
        <el-table-column type="selection" width="55"></el-table-column>
        <el-table-column
          label="角色名称"
          prop="name"
          :show-overflow-tooltip="true"
        />
        <el-table-column
          label="权限字符"
          prop="key"
          :show-overflow-tooltip="true"
        />
        <el-table-column label="状态" align="center" prop="status">
          <template #default="scope">
            <y-dict-tag
              :options="sys_enable_disable"
              :value="scope.row.status"
            />
          </template>
        </el-table-column>
        <el-table-column
          label="创建时间"
          align="center"
          prop="create_time"
          width="180"
        >
          <template #default="scope">
            <span>{{ parseTime(scope.row.create_time) }}</span>
          </template>
        </el-table-column>
      </el-table>
      <y-pagination
        v-show="total > 0"
        :total="total"
        v-model:page="queryParams.page"
        v-model:limit="queryParams.limit"
        @pagination="getList"
      />
    </el-row>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确 定</el-button>
        <el-button @click="visible = false">取 消</el-button>
      </div>
    </template>
  </el-dialog>
</template>

<script setup name="SelectRole">
import { authRoleAdd, unrelatedRoleList } from "@/api/sys/user";

const props = defineProps({
  userId: {
    type: [Number, String],
  },
});

const { proxy } = getCurrentInstance();
const { sys_enable_disable } = proxy.useDict("sys_enable_disable");

const roleList = ref([]);
const visible = ref(false);
const total = ref(0);
const roleIds = ref([]);

const queryParams = reactive({
  userId: undefined,
  name: undefined,
  key: undefined,
  page: 1,
  limit: 10,
});

// 显示弹框
function show() {
  queryParams.userId = props.userId;
  getList();
  visible.value = true;
}
/**选择行 */
function clickRow(row) {
  proxy.$refs["refTable"].toggleRowSelection(row);
}

// 多选框选中数据
function handleSelectionChange(selection) {
  roleIds.value = selection.map((item) => item.id);
}
// 查询表数据
function getList() {
  unrelatedRoleList(queryParams).then((response) => {
    roleList.value = response.data;
    total.value = response.total;
  });
}
/** 搜索按钮操作 */
function handleQuery() {
  queryParams.page = 1;
  getList();
}
/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef");
  handleQuery();
}
const emit = defineEmits(["ok"]);
/** 选择授权用户操作 */
function submit() {
  authRoleAdd({ userId: queryParams.userId, roleIds: roleIds.value }).then(
    (response) => {
      proxy.$modal.msgSuccess(response.msg);
      if (response.code === 200) {
        visible.value = false;
        emit("ok");
      }
    }
  );
}

defineExpose({
  show,
});
</script>
