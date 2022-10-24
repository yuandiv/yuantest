<template>
  <y-dialog
    v-model="open"
    :title="title"
    :before-close="beforeClose"
    width="800px"
    append-to-body
  >
    <y-form ref="addRef" :model="form" :rules="rules" :rows="rows" />
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script>
import { listProduct } from "@/api/pms/product";
import { listVersion } from "@/api/pms/version";
import { listModule } from "@/api/pms/module";
import { listUser } from "@/api/system/user";
import YDialog from "@/components/YDialog";
import YForm from "@/components/YForm";

export default {
  name: "AddMod",
  components: { YDialog, YForm },
  data() {
    const dicts = this.useDict("sys_normal_disable");
    const rules = {
      product: [
        { required: true, message: "产品名称不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "模块名称不能为空", trigger: "blur" }],
    };
    const queryParams = ref({
      nopaginate: true,
      product: undefined,
    });
    return {
      rules: rules,
      dicts: dicts,
      queryParams: queryParams,
      rows: [
        [
          {
            label: "所属产品",
            prop: "product",
            component: "Select",
            placeholder: "请选择所属产品",
            options: listProduct,
            change: this.changeProductOptions,
          },
          {
            label: "所属版本",
            prop: "version",
            component: "Select",
            placeholder: "请选择所属版本",
            options: listVersion,
            change: this.changeVersionOptions,
          },
        ],
        [
          {
            label: "模块名称",
            prop: "name",
            component: "Input",
            placeholder: "请输入名称",
          },
          {
            label: "父模块",
            prop: "parent",
            component: "Select",
            placeholder: "请选择父模块",
            options: listModule,
          },
        ],
        [
          {
            label: "负责人",
            prop: "owner",
            component: "Select",
            placeholder: "请选择负责人",
            options: listUser,
          },
          {
            label: "状态",
            prop: "status",
            component: "Radio",
            options: dicts["sys_normal_disable"],
          },
        ],
        [
          {
            label: "模块描述",
            prop: "desc",
            component: "Input",
            type: "textarea",
            placeholder: "请输入描述",
          },
        ],
        [
          {
            label: "备注",
            prop: "remark",
            component: "Input",
            type: "textarea",
            placeholder: "请输入内容",
          },
        ],
      ],
    };
  },
  props: {
    form: { type: Object, default: {} },
  },
  methods: {
    /** 表单重置 */
    reset() {
      this.form = {
        isauto: "Y",
        status: "0",
        priority: "0",
      };
      this.resetForm("addRef");
    },

    /** 提交按钮事件 */
    submit() {
      this.$refs.addRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            this.updateModule(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.afterSumbit();
            });
          } else {
            this.addModule(this.form).then((response) => {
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

    /** 提交后事件 */
    afterSumbit() {
      this.$emit("afterSumbit");
    },

    /** 关闭前事件 */
    beforeClose() {
      this.$emit("beforeClose");
    },

    /** 获取选中的产品对象信息 */
    changeProductOptions(val) {
      this.queryParams.product = val;
      this.form.parent = undefined;
      this.form.version = undefined;
    },

    /** 获取选中的版本对象信息 */
    changeVersionOptions(val) {
      this.queryParams.version = val;
      this.form.parent = undefined;
    },
  },
  mounted() {
    console.log(this.form);
  },
};
</script>
