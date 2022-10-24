<template>
  <div>
    <y-form :rows="rows" />
  </div>
</template>

<script>
import { listProduct } from "@/api/pms/product";
import { listVersion } from "@/api/pms/version";
import { listModule } from "@/api/pms/module";
import { listRequirement } from "@/api/pms/requirement";
import { listUser } from "@/api/system/user";
import { listData } from "@/api/system/dict/data";
import YForm from "@/components/YForm";

export default {
  name: "Requirement",
  components: { YForm },
  data() {
    const dicts = this.useDict("sys_normal_disable");
    const rules = {
      product: [
        { required: true, message: "产品名称不能为空", trigger: "blur" },
      ],
      version: [
        { required: true, message: "版本名称不能为空", trigger: "blur" },
      ],
      module: [
        { required: true, message: "模块名称不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
      owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
      priority: [
        { required: true, message: "优先级不能为空", trigger: "blur" },
      ],
      desc: [{ required: true, message: "需求描述不能为空", trigger: "blur" }],
      criteria: [
        { required: true, message: "验收标准不能为空", trigger: "blur" },
      ],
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
            label: "所属模块",
            prop: "module",
            component: {
              com: "Select",
              model: this.form.module,
              placeholder: "请选择所属模块",
              options: listModule,
              change: this.changeModuleOptions,
            },
          },
          {
            label: "需求名称",
            prop: "name",
            component: {
              com: "Input",
              model: this.form.name,
              placeholder: "请输入名称",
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
            label: "优先级",
            prop: "priority",
            component: {
              com: "Select",
              model: this.form.priority,
              placeholder: "请选择优先级",
              options: listData,
              params: { type: "sys_priority_level" },
            },
          },
        ],
        [
          {
            label: "需求来源",
            prop: "cfrom",
            component: {
              com: "Select",
              model: this.form.cfrom,
              placeholder: "请选择需求来源",
              options: listData,
              params: { type: "pms_req_cfrom" },
            },
          },
          {
            label: "需求分类",
            prop: "type",
            component: {
              com: "Select",
              model: this.form.type,
              placeholder: "请选择需求分类",
              options: listData,
              params: { type: "pms_req_type" },
            },
          },
        ],
        [
          {
            label: "父需求",
            prop: "parent",
            component: {
              com: "Select",
              model: this.form.parent,
              placeholder: "请选择父需求",
              options: listRequirement,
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
            label: "需求描述",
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
            label: "验收标准",
            prop: "criteria",
            component: {
              com: "Input",
              type: "textarea",
              model: this.form.criteria,
              placeholder: "请输入验收标准",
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
      this.form.version = undefined;
      this.form.module = undefined;
      this.form.parent = undefined;
    },

    /** 获取选中的版本对象信息 */
    changeVersionOptions(val) {
      this.queryParams.version = val;
      this.form.module = undefined;
      this.form.parent = undefined;
    },

    /** 获取选中的模块对象信息 */
    changeModuleOptions(val) {
      this.queryParams.module = val;
      this.form.parent = undefined;
    },
  },
};
</script>
