<template>
  <div>
    <el-card>
      <div class="card-header">
        <h4><strong>需求完成情况</strong></h4>
      </div>
      <div class="card-body">
        <list-req></list-req>
      </div>
    </el-card>
  </div>
</template>

<script>
import ListReq from '../ListReq'

export default {
  name: "ReqCard",
  components: { ListReq },
};
</script>

<style scoped>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>