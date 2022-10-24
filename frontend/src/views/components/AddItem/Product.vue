<template>
  <div>
    <y-form :rows="rows" />
  </div>
</template>

<script>
import { listUser } from "@/api/system/user";
import { listData } from "@/api/system/dict/data";
import YForm from "@/components/YForm";

export default {
  name: "Product",
  components: { YForm },
  data() {
    const dicts = this.useDict("sys_normal_disable");
    const rules = {
      number: [
        { required: true, message: "产品编号不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "产品名称不能为空", trigger: "blur" }],
      type: [{ required: true, message: "产品类型不能为空", trigger: "blur" }],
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
            label: "产品名称",
            prop: "name",
            component: {
              com: "Input",
              model: this.form.name,
              placeholder: "请输入产品名称",
            },
          },
          {
            label: "产品编号",
            prop: "number",
            component: {
              com: "Input",
              model: this.form.number,
              placeholder: "请输入产品编号",
            },
          },
        ],
        [
          {
            label: "产品类型",
            prop: "type",
            component: {
              com: "Select",
              model: this.form.type,
              placeholder: "请选择产品类型",
              options: listData,
              params: { type: "pms_product_type" },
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
            label: "产品描述",
            prop: "desc",
            component: {
              com: "Input",
              type: "textarea",
              model: this.form.desc,
              placeholder: "请输入产品描述",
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
  methods: {},
};
</script>
