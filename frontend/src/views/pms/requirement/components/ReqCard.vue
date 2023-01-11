<template>
  <el-card>
    <div class="card-header">
      <h4><strong>需求完成情况</strong></h4>
    </div>
    <div class="card-body">
      <el-table v-loading="loading" :data="requirementList">
        <el-table-column label="序号" width="100" align="center" type="index">
          <template #default="scope">
            {{ scope.$index + (queryParams.page - 1) * queryParams.limit + 1 }}
          </template>
        </el-table-column>
        <el-table-column label="需求编号" width="300" align="center" prop="id" sortable />
        <el-table-column label="优先级" width="100" align="center" prop="priority" sortable :show-overflow-tooltip="true">
          <template #default="scope">
            <dict-tag :options="sys_priority_level" :value="scope.row.priority" />
          </template>
        </el-table-column>

        <el-table-column label="需求名称" width="300" align="center" prop="name" sortable :show-overflow-tooltip="true">
          <template #default="scope">
            <router-link :to="'/pms/requirement-info/index/' + scope.row.id" class="link-type">
              <span>{{ scope.row.name }}</span>
            </router-link>
          </template>
        </el-table-column>
        <el-table-column label="需求来源" width="100" align="center" prop="cfrom" :show-overflow-tooltip="true" sortable>
          <template #default="scope">
            <dict-tag :options="pms_req_cfrom" :value="scope.row.cfrom" />
          </template>
        </el-table-column>
        <el-table-column label="类别" align="center" prop="type" :show-overflow-tooltip="true" sortable>
          <template #default="scope">
            <dict-tag :options="pms_req_type" :value="scope.row.type" />
          </template>
        </el-table-column>
        <el-table-column label="状态" align="center" prop="status" sortable>
          <template #default="scope">
            <dict-tag :options="pms_req_status" :value="scope.row.status" />
          </template>
        </el-table-column>
      </el-table>
      <pagination class="card-pagination" v-show="total > 0" :total="total" v-model:page="queryParams.page"
        v-model:limit="queryParams.limit" @pagination="getList" />
    </div>
  </el-card>
</template>
  
<script setup name="ReqCard">
import { listRequirement } from "@/api/pms/requirement";

const { proxy } = getCurrentInstance();
const { pms_req_status, sys_priority_level, pms_req_cfrom, pms_req_type } = proxy.useDict("pms_req_status", "sys_priority_level", "pms_req_cfrom", "pms_req_type");

const total = ref(0);
const loading = ref(false);
const requirementList = ref([]);


const data = reactive({
  queryParams: {
    version: props.version,
    module: props.module,
    status: undefined,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

const props = defineProps({
  version: {
    type: String,
    default: undefined,
  },
  module: {
    type: String,
    default: undefined,
  },
});

/** 查询列表 */
function getList() {
  loading.value = true;
  listRequirement(queryParams.value).then((res) => {
    requirementList.value = res.data;
    total.value = res.total;
    loading.value = false;
  })
}
getList()
</script>

<style scoped>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.card-pagination {
  flex-direction: row-reverse;
  position: relative;
}
</style>