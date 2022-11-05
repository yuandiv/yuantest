<template>
  <div>
    <el-card>
      <div class="card-header">
        <h4><strong>缺陷解决情况</strong></h4>
      </div>
      <div class="card-body">
        <bug-list></bug-list>
      </div>
    </el-card>
  </div>
</template>

<script>
import BugList from './BugList'

export default {
  name: "ReqCard",
  components: { BugList },
};
</script>

<style scoped>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>