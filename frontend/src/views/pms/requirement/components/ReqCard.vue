<template>
  <div>
    <el-card>
      <div class="card-header">
        <h4><strong>需求完成情况</strong></h4>
      </div>
      <div class="card-body">
        <req-list></req-list>
      </div>
    </el-card>
  </div>
</template>

<script>
import ReqList from '../ReqList'

export default {
  name: "ReqCard",
  components: { ReqList },
};
</script>

<style scoped>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>