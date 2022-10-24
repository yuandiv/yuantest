<template>
  <y-dialog
    v-model="open"
    :title="title"
    :before-close="beforeClose"
    width="800px"
    append-to-body
  >
    <keep-alive>
      <component ref="comRef" :is="this.type" :form="form"></component>
    </keep-alive>

    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script>
import YDialog from "@/components/YDialog";
import Version from "./Version";
import Module from "./Module";
import Requirement from "./Requirement";
import Testcase from "./Testcase";
import Product from "./Product";

export default {
  name: "AddItem",
  components: { YDialog, Version, Module, Requirement, Testcase, Product },
  data() {
    return {};
  },
  props: {
    form: { type: Object, default: {} },
    open: { type: Boolean, default: false },
    title: { type: String, default: "" },
    type: { type: String, default: "product" },
  },
  methods: {
    // init() {
    //   this.$refs.comRef.init();
    // },

    // reset() {
    //   console.log(this.$refs);
    //   this.$refs.comRef.reset();
    // },

    afterSumbit() {
      this.$emit("afterSumbit");
    },

    beforeClose() {
      this.$emit("beforeClose");
    },

    // /** 表单初始化更新 */
    // init() {
    //   this.get(this.id).then((response) => {
    //     this.form = response.data;
    //     this.productOptions = this.initOptions(
    //       this.form.product,
    //       this.form.product_name
    //     );
    //     this.versionOptions = this.initOptions(
    //       this.form.version,
    //       this.form.version_name
    //     );
    //     this.moduleOptions = this.initOptions(
    //       this.form.module,
    //       this.form.module_name
    //     );
    //     this.ownerOptions = this.initOptions(
    //       this.form.owner,
    //       this.form.owner_name,
    //       "username"
    //     );
    //     this.parentOptions = this.initOptions(
    //       this.form.parent,
    //       this.form.parent_name
    //     );
    //     this.reqsOptions = this.initOptions(
    //       this.form.reqs,
    //       this.form.parent_name
    //     );
    //   });
    // },

    // /** 表单重置 */
    // reset() {
    //   this.form = {
    //     isauto: "Y",
    //     status: "0",
    //     priority: "0",
    //   };
    //   this.resetForm("addRef");
    // },

    // /**表单信息变更 */
    // change() {
    //   this.init();
    // },

    // /** 打开对话框事件 */
    // beforeOpen() {
    //   switch (this.operType) {
    //     case "update":
    //       this.init();
    //     case "change":
    //       this.change();
    //     default:
    //       this.reset();
    //   }
    // },

    /** 提交按钮事件 */
    submit() {
      this.$refs.addRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            this.update(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.afterSumbit();
            });
          } else {
            this.add(this.form).then((response) => {
              this.$modal.msgSuccess("新增成功");
              this.afterSumbit();
            });
          }
        }
      });
    },

    /** 关闭按钮事件 */
    cancel() {
      this.beforeClose();
    },
  },
};
</script>
