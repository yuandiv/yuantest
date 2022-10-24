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
    const dicts = this.useDict("sys_yes_no", "sys_normal_disable");
    const rules = {
      number: [
        { required: true, message: "用例编号不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
      product: [
        { required: true, message: "产品名称不能为空", trigger: "blur" },
      ],
      version: [
        { required: true, message: "版本名称不能为空", trigger: "blur" },
      ],
      module: [
        { required: true, message: "模块名称不能为空", trigger: "blur" },
      ],
      level: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
      stage: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
      isauto: [{ required: true, message: "优先级不能为空", trigger: "blur" }],
      status: [
        { required: true, message: "需求描述不能为空", trigger: "blur" },
      ],
      reqs: [{ required: true, message: "验收标准不能为空", trigger: "blur" }],
      steps: [{ required: true, message: "验收标准不能为空", trigger: "blur" }],
      expect: [
        { required: true, message: "验收标准不能为空", trigger: "blur" },
      ],
    };
    const queryParams = ref({
      nopaginate: true,
      product: undefined,
    });
    return {
      dicts: dicts,
      rules: rules,
      queryParams: queryParams,
      rows: [
        [
          {
            label: "用例编号",
            prop: "number",
            component: {
              com: "Input",
              model: this.form.number,
              placeholder: "请输入用例编号",
            },
          },
          {
            label: "用例名称",
            prop: "name",
            component: {
              com: "Input",
              model: this.form.name,
              placeholder: "请输入用例名称",
            },
          },
        ],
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
            label: "用例类型",
            prop: "type",
            component: {
              com: "Select",
              model: this.form.type,
              placeholder: "请选择用例类型",
              options: listData,
              params: { type: "tms_tc_type" },
            },
          },
        ],
        [
          {
            label: "用例级别",
            prop: "level",
            component: {
              com: "Select",
              model: this.form.level,
              placeholder: "请选择用例级别",
              options: listData,
              params: { type: "sys_priority_level" },
            },
          },
          {
            label: "适用阶段",
            prop: "stage",
            component: {
              com: "Select",
              model: this.form.stage,
              placeholder: "请选择适用阶段",
              options: listData,
              params: { type: "tms_tc_stage" },
            },
          },
        ],
        [
          {
            label: "是否可自动化",
            prop: "status",
            component: {
              com: "Radio",
              model: this.form.status,
              options: dicts["sys_yes_no"],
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
            label: "关联需求",
            prop: "reqs",
            component: {
              com: "Select",
              model: this.form.reqs,
              placeholder: "请选择关联需求",
              multiple: true,
              options: listRequirement,
            },
          },
        ],
        [
          {
            label: "预置条件",
            prop: "precondition",
            component: {
              com: "Input",
              type: "textarea",
              model: this.form.precondition,
              placeholder: "请输入预置条件",
            },
          },
        ],
        [
          {
            label: "组网环境",
            prop: "net",
            component: {
              com: "Input",
              type: "textarea",
              model: this.form.net,
              placeholder: "请输入组网环境",
            },
          },
        ],
        [
          {
            label: "自动化参数",
            prop: "autoparams",
            component: {
              com: "Input",
              type: "textarea",
              model: this.form.autoparams,
              placeholder: "请输入自动化参数",
            },
          },
        ],
        [
          {
            label: "操作步骤",
            prop: "steps",
            component: {
              com: "Input",
              type: "textarea",
              model: this.form.steps,
              placeholder: "请输入操作步骤",
            },
          },
        ],
        [
          {
            label: "期望结果",
            prop: "expect",
            component: {
              com: "Input",
              type: "textarea",
              model: this.form.expect,
              placeholder: "请输入期望结果",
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
