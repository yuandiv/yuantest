<template>
  <el-dialog v-loading="loading" v-model="open" :title="title" @open="dialogOpen" :before-close="beforeClose" width="800px" append-to-body>
    <el-form ref="addRequirementRef" :model="form" :rules="rules" :label-position="labelPosition" size="default"
      label-width="120px">
      <slot></slot>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </template>
  </el-dialog>
</template>

<script>

export default {
  name: "AddDialog",
  components: {},
  data() {
    return {
    };
  },
  props: {
    open: {
      type: Boolean,
      default: false,
    },
    title: {
      type: String,
      default: "",
    },
    form: {
      type: Object,
      default: {},
    },
    rules:{
      type: Object,
      default: {},
    },
    loading:{
      type: Boolean,
      default: false,
    },
    labelPosition:{
      type: String,
      default: "top",
    }
  },
  emits: ["afterSumbit", "beforeClose"],
  methods: {
    /** 打开对话框事件 */
    dialogOpen() {
      this.$emit("dialogOpen");
    },

    /** 提交事件 */
    submit() {
      this.$emit("afterSumbit");
    },

    /** 提交后事件 */
    afterSumbit() {
      this.$emit("afterSumbit");
    },

    /** 关闭前事件 */
    beforeClose() {
      this.$emit("beforeClose");
    },

    /** 关闭事件 */
    cancel() {
      this.beforeClose();
    },
  },
};
</script>