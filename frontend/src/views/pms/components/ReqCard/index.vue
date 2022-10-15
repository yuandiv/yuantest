<template>
  <div>
    <add-card @cardRefresh="cardRefresh">
      <el-table v-loading="loadingReq" :data="requirementList">
          <el-table-column label="ID" width="100" align="center" prop="id" sortable />
          <el-table-column label="优先级" width="100" align="center" prop="priority" sortable
            :show-overflow-tooltip="true">
            <template #default="scope">
              <dict-tag :options="dicts['sys_priority_level']" :value="scope.row.priority" />
            </template>
          </el-table-column>

          <el-table-column label="需求名称" align="center" prop="name" sortable :show-overflow-tooltip="true">
            <template #default="scope">
              <router-link :to="'/pms/requirement-info/index/' + scope.row.id" class="link-type">
                <span>{{ scope.row.name }}</span>
              </router-link>
            </template>
          </el-table-column>
          <el-table-column label="需求来源" align="center" prop="cfrom" :show-overflow-tooltip="true" sortable>
            <template #default="scope">
              <dict-tag :options="dicts['pms_req_cfrom']" :value="scope.row.cfrom" />
            </template>
          </el-table-column>
          <el-table-column label="类别" align="center" prop="type" :show-overflow-tooltip="true" sortable>
            <template #default="scope">
              <dict-tag :options="dicts['pms_req_type']" :value="scope.row.type" />
            </template>
          </el-table-column>
          <el-table-column label="状态" align="center" prop="status" sortable>
            <template #default="scope">
              <dict-tag :options="dicts['sys_normal_disable']" :value="scope.row.status" />
            </template>
          </el-table-column>
        </el-table>
    </add-card>
  </div>
</template>

<script>
import { listRequirement } from "@/api/pms/requirement";
import AddCard from '../AddCard'

export default {
  name: "Requirement",
  components: { AddCard },
  data() {
    const dicts = this.useDict(
      "sys_normal_disable",
      "sys_priority_level",
      "pms_req_cfrom",
      "pms_req_type"
    );
    const queryParams = ref({
      page: 1,
      limit: 10,
      product: undefined,
      module: undefined,
      name: undefined,
      status: undefined,
    });

    return {
      id: null,
      total: 0,
      dicts: dicts,
      loadingReq: false,
      queryParams: queryParams,
      requirementList: [],
    };
  },
  methods: {
    /** 查询列表 */
    getList() {
      this.loadingReq = true;
      listRequirement(this.queryParams).then(
        (response) => {
          this.loadingReq = false;
          this.requirementList = response.data;
          this.total = response.total;
        }
      );
    },

    cardRefresh(){
      this.getList()
    }
  },
  mounted() {
    this.getList();
  },
};
</script>

<style scoped>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>