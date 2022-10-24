<template>
  <div>
    <y-form :rows="rows" />
  </div>
</template>

<script>
import { listProduct } from "@/api/pms/product";
import { listVersion } from "@/api/pms/version";
import { listUser } from "@/api/system/user";
import YForm from "@/components/YForm";

export default {
  name: "Version",
  components: { YForm },
  data() {
    const rules = {
      product: [
        { required: true, message: "产品名称不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "版本名称不能为空", trigger: "blur" }],
    };
    const queryParams = ref({
      nopaginate: true,
      product: undefined,
    });
    return {
      rules: rules,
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
            label: "名称/编号",
            prop: "name",
            component: {
              com: "Input",
              model: this.form.name,
              placeholder: "请输入名称/编号",
            },
          },
        ],
        [
          {
            label: "源码地址",
            prop: "source",
            component: {
              com: "Input",
              model: this.form.source,
              placeholder: "请输入源代码库地址，如SVN、GIT仓库地址",
            },
          },
          {
            label: "下载地址",
            prop: "download",
            component: {
              com: "Input",
              model: this.form.download,
              placeholder: "请输入版本下载地址",
            },
          },
        ],
        [
          {
            label: "父版本",
            prop: "parent",
            component: {
              com: "Select",
              model: this.form.parent,
              placeholder: "请选择父版本",
              options: listVersion,
            },
          },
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
        ],
        [
          {
            label: "版本描述",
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
    },
  },
};
</script>
