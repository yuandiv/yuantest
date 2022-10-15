<template>
  <div>
    <el-card>
      <template #header>
        <div class="card-header">
          <span><strong>已完成的需求</strong></span>
          <el-dropdown @command="handleCommand" trigger="click">
            <el-button icon="MoreFilled" text></el-button>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="refresh">刷新</el-dropdown-item>
                <el-dropdown-item command="edit">编辑</el-dropdown-item>
                <el-dropdown-item command="hide">隐藏</el-dropdown-item>
                <el-divider />
                <el-dropdown-item command="addCard">添加卡片</el-dropdown-item>
                <el-dropdown-item command="restore">恢复默认</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </template>
      <div class="card-body">
        <slot></slot>
      </div>
    </el-card>
  </div>
</template>

<script>
import { ElMessage } from 'element-plus'

export default {
  name: "AddCard",
  components: {},
  data() {
    return {

    }
  },
  emits: ['cardRefresh'],
  methods: {

    cardRefresh() {
      this.$emit("cardRefresh");
    },

    /** DropDownItem 触发事件 */
    handleCommand(command) {
      ElMessage(`click on item ${command}`)
      switch (command) {
        default:
          this.cardRefresh();
      }
    }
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