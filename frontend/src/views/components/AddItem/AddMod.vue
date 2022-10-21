<template>
  <div>
    <y-form :rows="rows" />
  </div>
</template>

<script>
import { listProduct } from "@/api/pms/product";
import { listVersion } from "@/api/pms/version";
import { listModule } from "@/api/pms/module";
import { listUser } from "@/api/system/user";
import YForm from "@/components/YForm";

export default {
  name: "AddMod",
  components: { YForm },
  data() {
    const dicts = this.useDict(
      "sys_yes_no",
      "pms_product_type",
      "sys_priority_level",
      "sys_normal_disable",
      "pms_req_cfrom",
      "pms_req_type",
      "tms_tc_type",
      "tms_tc_stage"
    );
    const queryParams = ref({
      nopaginate: true,
      product: undefined,
    });
    return {
      dicts: dicts,
      queryParams: queryParams,
      rows: [
        [
          {
            label: "所属产品",
            prop: "product",
            component: {
              com: "Select",
              model: this.form.product,
              placeholder: "请选择所属产品",
              options: listProduct,
              change: this.changeProductOptions,
            },
          },
          {
            label: "所属版本",
            prop: "version",
            component: {
              com: "Select",
              model: this.form.version,
              placeholder: "请选择所属版本",
              options: listVersion,
              change: this.changeVersionOptions,
            },
          },
        ],
        [
          {
            label: "模块名称",
            prop: "name",
            component: {
              com: "Input",
              model: this.form.name,
              placeholder: "请输入名称",
            },
          },
          {
            label: "父模块",
            prop: "parent",
            component: {
              com: "Select",
              model: this.form.parent,
              placeholder: "请选择父模块",
              options: listModule,
            },
          },
        ],
        [
          {
            label: "负责人",
            prop: "owner",
            component: {
              com: "Select",
              model: this.form.owner,
              placeholder: "请选择负责人",
              options: listUser,
            },
          },
          {
            label: "状态",
            prop: "status",
            component: {
              com: "Radio",
              model: this.form.status,
              options: dicts["sys_normal_disable"],
            },
          },
        ],
        [
          {
            label: "模块描述",
            prop: "desc",
            component: {
              com: "Input",
              type: "textarea",
              model: this.form.desc,
              placeholder: "请输入描述",
            },
          },
        ],
        [
          {
            label: "备注",
            prop: "remark",
            component: {
              com: "Input",
              type: "textarea",
              model: this.form.remark,
              placeholder: "请输入内容",
            },
          },
        ],
      ],
    };
  },
  props: {
    form: {
      type: Object,
      default: {},
    },
  },
  methods: {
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
};
</script>
