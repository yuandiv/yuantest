<template>
  <y-dialog v-model="show" :title="title" @open="open">
    <el-form ref="dialogFormRef" :model="form" :rules="rules" :label-position="labelPosition" size="default"
      label-width="120px">
      <slot></slot>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </template>
  </y-dialog>
</template>
  
<script>
import YDialog from '@/components/YDialog'

export default {
  name: "DialogForm",
  components: { YDialog },
  data() {
    return {
      form: {},
    };
  },
  props: {
    show: {
      type: Boolean,
      default: false,
    },
    title: {
      type: String,
      default: "",
    },
    rules:{
      type: Object,
      default: {},
    },
    operType: {
      type: String,
      default: "add",
    },
    labelPosition:{
      type: String,
      default: "top",
    }
  },
  methods: {

    /** 表单初始化更新 */
    init() {
      this.emit('init')
    },

    /** 表单重置 */
    reset() {
      this.$refs("dialogFormRef").resetFields();
    },

    /** 打开对话框事件 */
    open() {
      switch (this.operType) {
        case "update":
          this.init();
        default:
          this.reset();
      }
    },

    /** 提交按钮事件 */
    submit() {
      this.$emit("submit");
    },

    /** 关闭按钮事件 */
    cancel() {
      if (this.show) {
        this.$emit("update:show", false);
      }
    },
  },
};
</script>