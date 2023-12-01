<template>
  <div>
    <el-card>
      <div class="card-header">
        <h4><strong>缺陷解决情况</strong></h4>
      </div>
      <div class="card-body">
        <el-table v-loading="loading" :data="bugList">
          <el-table-column type="selection" width="55" align="center" />
          <el-table-column label="ID" width="100" align="center" prop="id" v-if="columns[0].visible" sortable />
          <el-table-column label="缺陷编号" width="180" align="center" prop="number" v-if="columns[1].visible" sortable
            :show-overflow-tooltip="true">
            <template #default="scope">
              <router-link :to="'/tms/bug-info/index/' + scope.row.id" class="link-type">
                <span>{{ scope.row.number }}</span>
              </router-link>
            </template>
          </el-table-column>
          <el-table-column label="优先级" width="100" align="center" prop="priority" v-if="columns[2].visible" sortable
            :show-overflow-tooltip="true">
            <template #default="scope">
              <y-dict-tag :options="sys_priority_level" :value="scope.row.priority" />
            </template>
          </el-table-column>
          <el-table-column label="严重性" width="100" align="center" prop="gravity" v-if="columns[3].visible" sortable
            :show-overflow-tooltip="true">
            <template #default="scope">
              <y-dict-tag :options="sys_gravity_level" :value="scope.row.gravity" />
            </template>
          </el-table-column>
          <el-table-column label="缺陷名称" width="300" align="center" prop="name" v-if="columns[4].visible" sortable
            :show-overflow-tooltip="true" />
          <el-table-column label="所属产品" width="100" align="center" prop="product.label" v-if="columns[5].visible"
            :show-overflow-tooltip="true" sortable />
          <el-table-column label="所属模块" width="100" align="center" prop="module.label" v-if="columns[6].visible"
            :show-overflow-tooltip="true" sortable />
          <el-table-column label="缺陷类型" width="100" align="center" prop="type" v-if="columns[7].visible"
            :show-overflow-tooltip="true" sortable>
            <template #default="scope">
              <y-dict-tag :options="tms_bug_type" :value="scope.row.type" />
            </template>
          </el-table-column>
          <el-table-column label="是否线上问题" width="200" align="center" prop="is_online" v-if="columns[8].visible"
            :show-overflow-tooltip="true" sortable>
            <template #default="scope">
              <y-dict-tag :options="sys_yes_no" :value="scope.row.is_online" />
            </template>
          </el-table-column>
          <el-table-column label="状态" width="100" align="center" prop="status" v-if="columns[9].visible" sortable>
            <template #default="scope">
              <y-dict-tag :options="sys_normal_disable" :value="scope.row.status" />
            </template>
          </el-table-column>
          <el-table-column label="创建人" width="100" align="center" prop="creator_name" v-if="columns[10].visible" sortable
            :show-overflow-tooltip="true" />
          <el-table-column label="创建时间" align="center" prop="create_time" v-if="columns[11].visible" width="160" sortable
            :show-overflow-tooltip="true">
            <template #default="scope">
              <span>{{ parseTime(scope.row.create_time) }}</span>
            </template>
          </el-table-column>
        </el-table>

        <!--列表分页-->
        <y-pagination v-show="total > 0" :total="total" v-model:page="queryParams.page" v-model:limit="queryParams.limit"
          @pagination="getList" />
      </div>
    </el-card>
  </div>
</template>

<script setup name="BugCard">
import { listBug } from "@/api/pms/bug";

const { proxy } = getCurrentInstance();
const {
  sys_normal_disable,
  sys_priority_level,
  sys_gravity_level,
  tms_bug_type,
  sys_yes_no,
} = proxy.useDict(
  "sys_normal_disable",
  "sys_priority_level",
  "sys_gravity_level",
  "tms_bug_type",
  "sys_yes_no"
);

const total = ref(0);
const loading = ref(false);
const bugList = ref([]);

const data = reactive({
  queryParams: {
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

/** 查询列表 */
function getList() {
  loading.value = true;
  listBug(queryParams.value).then(
    (response) => {
      loading.value = false;
      bugList.value = response.data;
      total.value = response.total;
    }
  );
}
getList();
</script>

<style scoped>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>