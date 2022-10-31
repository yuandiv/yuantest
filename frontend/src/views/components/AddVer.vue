<template>
  <y-dialog
    v-model="open"
    :title="title"
    @open="beforeOpen"
    :before-close="beforeClose"
    width="800px"
    append-to-body
  >
    <el-form
      ref="addRef"
      :model="form"
      :rules="rules"
      :label-position="labelPosition"
      size="default"
      label-width="120px"
    >
      <el-row :gutter="10" v-for="row in rows">
        <el-col :span="24 / row.length" v-for="col in row">
          <el-form-item :label="col.label" :prop="col.prop">
            <y-select
              v-if="col.component === 'Select'"
              v-model="form[col.prop]"
              :placeholder="col.placeholder"
              :options="col.options"
              :type="col.type"
              :getOptions="col.getOptions"
              :params="this.queryParams"
              @change="col.change"
              :multiple="col.multiple"
            />
            <y-radio
              v-else-if="col.component === 'Radio'"
              v-model="form[col.prop]"
              :options="col.options"
            />
            <el-date-picker
              v-else-if="col.component === 'DatePicker'"
              v-model="form[col.prop]"
              :type="col.type"
              :placeholder="col.placeholder"
              :default-time="col.defaultTime"
              style="width: 100%"
            />
            <el-input
              v-else="col.component === 'Input'"
              v-model="form[col.prop]"
              :type="col.type"
              :placeholder="col.placeholder"
            />
          </el-form-item>
        </el-col>
      </el-row>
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
import { listProduct } from "@/api/pms/product";
import { listVersion } from "@/api/pms/version";
import { listModule } from "@/api/pms/module";
import { listRequirement } from "@/api/pms/requirement";
import { listTestCase } from "@/api/tms/testcase";
import { listUser } from "@/api/system/user";
import YDialog from "@/components/YDialog";
import YSelect from "@/components/YSelect";
import YRadio from "@/components/YRadio";

export default {
  name: "AddVer",
  components: { YDialog, YSelect, YRadio },
  data() {
    const dicts = this.useDict(
      "sys_yes_no",
      "sys_gravity_level",
      "sys_priority_level",
      "sys_normal_disable",
      "pms_product_type",
      "pms_req_cfrom",
      "pms_req_type",
      "tms_tc_type",
      "tms_tc_stage",
      "tms_bug_type",
      "tms_mod_type"
    );
    const queryParams = ref({
      nopaginate: true,
      product: undefined,
      version: undefined,
      module: undefined,
      name: undefined,
    });
    return {
      form: {},
      dicts: dicts,
      labelPosition: "top",
      queryParams: queryParams,
      rows: [
        [
          {
            label: "所属产品",
            prop: "product",
            component: "Select",
            placeholder: "请选择所属产品",
            options: this.initOptions(
              this.form.product,
              this.form.product_name
            ),
            getOptions: listProduct,
            change: this.changeProductOptions,
          },
          {
            label: "名称/编号",
            prop: "name",
            component: "Input",
            placeholder: "请输入名称/编号",
          },
        ],
        [
          {
            label: "源码地址",
            prop: "source",
            component: "Input",
            placeholder: "请输入源代码库地址，如SVN、GIT仓库地址",
          },
          {
            label: "下载地址",
            prop: "download",
            component: "Input",
            placeholder: "请输入版本下载地址",
          },
        ],
        [
          {
            label: "父版本",
            prop: "parent",
            component: "Select",
            placeholder: "请选择父版本",
            options: this.initOptions(this.form.parent, this.form.parent_name),
            getOptions: listVersion,
          },
          {
            label: "负责人",
            prop: "owner",
            component: "Select",
            placeholder: "请选择负责人",
            options: this.initOptions(this.form.owner, this.form.owner_name),
            getOptions: listUser,
          },
        ],
        [
          {
            label: "版本描述",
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
      rules: {
        product: [
          { required: true, message: "产品名称不能为空", trigger: "blur" },
        ],
        name: [
          { required: true, message: "版本名称不能为空", trigger: "blur" },
        ],
      },
    };
  },
  props: {
    id: { type: Number, default: null },
    open: { type: Boolean, default: false },
    type: { type: String, default: "product" },
    title: { type: String, default: "" },
    operType: { type: String, default: "add" },
    getMethod: { type: Function, default: undefined },
    addMethod: { type: Function, default: undefined },
    updateMethod: { type: Function, default: undefined },
  },
  methods: {
    /** 获取选中的产品对象信息 */
    changeProductOptions(val) {
      this.queryParams.product = val;
      this.form.version = undefined;
      this.form.module = undefined;
      this.form.parent = undefined;
    },

    /** 获取选中的模块对象信息 */
    changeModuleOptions(val) {
      this.queryParams.module = val;
      this.form.parent = undefined;
    },

    /** 获取选中的模块对象信息 */
    changeModTypeOptions(val) {},

    /** 打开对话框事件 */
    beforeOpen() {
      switch (this.operType) {
        case "update":
          this.getMethod(this.id).then((res) => {
            this.form = res.data;
            this.queryParams.product = this.form.product;
            this.queryParams.version = this.form.version;
            this.queryParams.module = this.form.model;
          });
        default:
          this.form = {
            isauto: "Y",
            isOnline: "N",
            status: "0",
            priority: "0",
          };
          this.resetForm("addRef");
      }
    },

    afterSumbit() {
      this.$emit("afterSumbit");
    },

    beforeClose() {
      this.$emit("beforeClose");
    },

    /** 提交按钮事件 */
    submit() {
      this.$refs.addRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            this.updateMethod(this.form).then((res) => {
              this.$modal.msgSuccess("修改成功");
              this.afterSumbit();
            });
          } else {
            this.addMethod(this.form).then((res) => {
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
