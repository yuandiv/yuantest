<template>
  <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
    <el-form ref="addRef" :model="form" :rules="getRules" :label-position="labelPosition" size="default"
      label-width="120px">
      <el-row :gutter="10" v-for="row in getDatas">
        <el-col :span="24 / row.length" v-for="col in row">
          <el-form-item :label="col.label" :prop="col.prop">
            <y-select v-if="col.component === 'Select'" v-model="form[col.prop]" :placeholder="col.placeholder"
              :options="col.options" :getOptions="col.getOptions" :params="col.params" @change="col.change" />
            <y-radio v-else-if="col.component === 'Radio'" v-model="form[col.prop]" :options="col.options" />
            <el-input v-else="col.component === 'Input'" v-model="form[col.prop]" :type="col.type"
              :placeholder="col.placeholder" />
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
import { listUser } from "@/api/system/user";
import YDialog from "@/components/YDialog";
import YSelect from "@/components/YSelect";
import YRadio from "@/components/YRadio";

export default {
  name: "AddItem",
  components: { YDialog, YSelect, YRadio },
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
      name: undefined,
      product: undefined,
      version: undefined,
      module: undefined,
    });
    return {
      form: {},
      dicts: dicts,
      labelPosition: "top",
      queryParams: queryParams,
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
  computed: {
    getDatas() {
      switch (this.type) {
        case "version":
          return [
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
                options: this.initOptions(
                  this.form.parent,
                  this.form.parent_name
                ),
                getOptions: listVersion,
              },
              {
                label: "负责人",
                prop: "owner",
                component: "Select",
                placeholder: "请选择负责人",
                options: this.initOptions(
                  this.form.owner,
                  this.form.owner_name
                ),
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
          ];
        case "module":
          return [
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
                label: "所属版本",
                prop: "version",
                component: "Select",
                placeholder: "请选择所属版本",
                options: this.initOptions(
                  this.form.version,
                  this.form.version_name
                ),
                getOptions: listVersion,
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
                options: this.initOptions(
                  this.form.parent,
                  this.form.parent_name
                ),
                getOptions: listModule,
              },
            ],
            [
              {
                label: "负责人",
                prop: "owner",
                component: "Select",
                placeholder: "请选择负责人",
                options: this.initOptions(
                  this.form.owner,
                  this.form.owner_name
                ),
                getOptions: listUser,
              },
              {
                label: "状态",
                prop: "status",
                component: "Radio",
                options: this.dicts["sys_normal_disable"],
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
          ];
        case "requirement":
          return [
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
                label: "所属版本",
                prop: "version",
                component: "Select",
                placeholder: "请选择所属版本",
                options: this.initOptions(
                  this.form.version,
                  this.form.version_name
                ),
                getOptions: listVersion,
                change: this.changeVersionOptions,
              },
            ],
            [
              {
                label: "所属模块",
                prop: "module",
                component: "Select",
                placeholder: "请选择所属模块",
                options: this.initOptions(
                  this.form.module,
                  this.form.module_name
                ),
                getOptions: listModule,
                change: this.changeModuleOptions,
              },
              {
                label: "需求名称",
                prop: "name",
                component: "Input",
                placeholder: "请输入名称",
              },
            ],
            [
              {
                label: "负责人",
                prop: "owner",
                component: "Select",
                placeholder: "请选择负责人",
                options: this.initOptions(
                  this.form.owner,
                  this.form.owner_name
                ),
                getOptions: listUser,
              },
              {
                label: "优先级",
                prop: "priority",
                component: "Select",
                placeholder: "请选择优先级",
                options: this.dicts["sys_priority_level"],
              },
            ],
            [
              {
                label: "需求来源",
                prop: "cfrom",
                component: "Select",
                placeholder: "请选择需求来源",
                options: this.dicts["pms_req_cfrom"],
              },
              {
                label: "需求分类",
                prop: "type",
                component: "Select",
                placeholder: "请选择需求分类",
                options: this.dicts["pms_req_type"],
              },
            ],
            [
              {
                label: "父需求",
                prop: "parent",
                component: "Select",
                placeholder: "请选择父需求",
                options: this.initOptions(
                  this.form.parent,
                  this.form.parent_name
                ),
                getOptions: listRequirement,
              },
              {
                label: "状态",
                prop: "status",
                component: "Radio",
                options: this.dicts["sys_normal_disable"],
              },
            ],
            [
              {
                label: "需求描述",
                prop: "desc",
                component: "Input",
                type: "textarea",
                placeholder: "请输入描述",
              },
            ],
            [
              {
                label: "验收标准",
                prop: "criteria",
                component: "Input",
                type: "textarea",
                placeholder: "请输入验收标准",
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
          ];
        case "testcase":
          return [
            [
              {
                label: "用例编号",
                prop: "number",
                component: "Input",
                placeholder: "请输入用例编号",
              },
              {
                label: "用例名称",
                prop: "name",
                component: "Input",
                placeholder: "请输入用例名称",
              },
            ],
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
                label: "所属版本",
                prop: "version",
                component: "Select",
                placeholder: "请选择所属版本",
                options: this.initOptions(
                  this.form.version,
                  this.form.version_name
                ),
                getOptions: listVersion,
                change: this.changeVersionOptions,
              },
            ],
            [
              {
                label: "所属模块",
                prop: "module",
                component: "Select",
                placeholder: "请选择所属模块",
                options: this.initOptions(
                  this.form.version,
                  this.form.version_name
                ),
                getOptions: listModule,
                change: this.changeModuleOptions,
              },
              {
                label: "用例类型",
                prop: "type",
                component: "Select",
                placeholder: "请选择用例类型",
                options: this.dicts["tms_tc_type"],
              },
            ],
            [
              {
                label: "用例级别",
                prop: "level",
                component: "Select",
                placeholder: "请选择用例级别",
                options: this.dicts["sys_priority_level"],
              },
              {
                label: "适用阶段",
                prop: "stage",
                component: "Select",
                placeholder: "请选择适用阶段",
                options: this.dicts["tms_tc_stage"],
              },
            ],
            [
              {
                label: "是否可自动化",
                prop: "isauto",
                component: "Radio",
                options: this.dicts["sys_yes_no"],
              },
              {
                label: "状态",
                prop: "status",
                component: "Radio",
                options: this.dicts["sys_normal_disable"],
              },
            ],
            [
              {
                label: "关联需求",
                prop: "reqs",
                component: "Select",
                placeholder: "请选择关联需求",
                multiple: true,
                getOptions: listRequirement,
              },
            ],
            [
              {
                label: "预置条件",
                prop: "precondition",
                component: "Input",
                type: "textarea",
                placeholder: "请输入预置条件",
              },
            ],
            [
              {
                label: "组网环境",
                prop: "net",
                component: "Input",
                type: "textarea",
                placeholder: "请输入组网环境",
              },
            ],
            [
              {
                label: "自动化参数",
                prop: "autoparams",
                component: "Input",
                type: "textarea",
                placeholder: "请输入自动化参数",
              },
            ],
            [
              {
                label: "操作步骤",
                prop: "steps",
                component: "Input",
                type: "textarea",
                placeholder: "请输入操作步骤",
              },
            ],
            [
              {
                label: "期望结果",
                prop: "expect",
                component: "Input",
                type: "textarea",
                placeholder: "请输入期望结果",
              },
            ],
            [
              {
                label: "其他描述",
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
          ];
        case "bug":
          return [
            [
              {
                label: "标题",
                prop: "name",
                component: "Input",
                placeholder: "请输入标题",
              },
            ],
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
                label: "所属版本",
                prop: "version",
                component: "Select",
                placeholder: "请选择所属版本",
                options: this.initOptions(
                  this.form.version,
                  this.form.version_name
                ),
                getOptions: listVersion,
                change: this.changeVersionOptions,
              },
            ],
            [
              {
                label: "所属模块",
                prop: "module",
                component: "Select",
                placeholder: "请选择所属模块",
                options: this.initOptions(
                  this.form.version,
                  this.form.version_name
                ),
                getOptions: listModule,
                change: this.changeModuleOptions,
              },
              {
                label: "影响版本",
                prop: "version",
                component: "Select",
                placeholder: "请选择所属版本",
                options: this.initOptions(
                  this.form.version,
                  this.form.version_name
                ),
                getOptions: listVersion,
                change: this.changeVersionOptions,
              },
            ],
            [
              {
                label: "缺陷类型",
                prop: "type",
                component: "Select",
                placeholder: "请选择缺陷类型",
                options: this.dicts["tms_bug_type"],
              },
              {
                label: "操作系统",
                prop: "os",
                component: "Select",
                placeholder: "请选择适用阶段",
                options: this.dicts["sys_oper_system"],
              },
            ],
            [
              {
                label: "浏览器",
                prop: "browser",
                component: "Select",
                placeholder: "请选择适用阶段",
                options: this.dicts["sys_oper_system"],
              },
              {
                label: "计划解决时间",
                prop: "planedTime",
                component: "Select",
                placeholder: "请选择适用阶段",
                options: this.dicts["sys_oper_system"],
              },
            ],
            [
              {
                label: "关联需求",
                prop: "reqs",
                component: "Select",
                placeholder: "请选择关联需求",
                multiple: true,
                getOptions: listRequirement,
              },
            ],
            [
              {
                label: "组网环境",
                prop: "net",
                component: "Input",
                type: "textarea",
                placeholder: "请输入组网环境",
              },
            ],
            [
              {
                label: "复现步骤",
                prop: "steps",
                component: "Input",
                type: "textarea",
                placeholder: "请输入操作步骤",
              },
            ],
            [
              {
                label: "其他描述",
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
          ];
        default:
          return [
            [
              {
                label: "产品名称",
                prop: "name",
                component: "Input",
                placeholder: "请输入产品名称",
              },
              {
                label: "产品编号",
                prop: "number",
                component: "Input",
                placeholder: "请输入产品编号",
              },
            ],
            [
              {
                label: "产品类型",
                prop: "type",
                component: "Select",
                placeholder: "请选择产品类型",
                options: this.dicts["pms_product_type"],
              },
              {
                label: "负责人",
                prop: "owner",
                component: "Select",
                placeholder: "请选择负责人",
                options: this.initOptions(
                  this.form.owner,
                  this.form.owner_name
                ),
                getOptions: listUser,
              },
            ],
            [
              {
                label: "状态",
                prop: "status",
                component: "Radio",
                options: this.dicts["sys_normal_disable"],
              },
            ],
            [
              {
                label: "产品描述",
                prop: "desc",
                component: "Input",
                type: "textarea",
                placeholder: "请输入产品描述",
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
          ];
      }
    },
    getRules() {
      switch (this.type) {
        case "version":
          return {
            product: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "版本名称不能为空", trigger: "blur" },
            ],
          };
          break;
        case "module":
          return {
            product: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "模块名称不能为空", trigger: "blur" },
            ],
          };
          break;
        case "requirement":
          return {
            product: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            version: [
              { required: true, message: "版本名称不能为空", trigger: "blur" },
            ],
            module: [
              { required: true, message: "模块名称不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "需求名称不能为空", trigger: "blur" },
            ],
            owner: [
              { required: true, message: "负责人不能为空", trigger: "blur" },
            ],
            priority: [
              { required: true, message: "优先级不能为空", trigger: "blur" },
            ],
            desc: [
              { required: true, message: "需求描述不能为空", trigger: "blur" },
            ],
            criteria: [
              { required: true, message: "验收标准不能为空", trigger: "blur" },
            ],
          };
          break;
        case "testcase":
          return {
            number: [
              { required: true, message: "用例编号不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "需求名称不能为空", trigger: "blur" },
            ],
            product: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            version: [
              { required: true, message: "版本名称不能为空", trigger: "blur" },
            ],
            module: [
              { required: true, message: "模块名称不能为空", trigger: "blur" },
            ],
            level: [
              { required: true, message: "需求名称不能为空", trigger: "blur" },
            ],
            stage: [
              { required: true, message: "负责人不能为空", trigger: "blur" },
            ],
            isauto: [
              { required: true, message: "优先级不能为空", trigger: "blur" },
            ],
            status: [
              { required: true, message: "需求描述不能为空", trigger: "blur" },
            ],
            reqs: [
              { required: true, message: "验收标准不能为空", trigger: "blur" },
            ],
            steps: [
              { required: true, message: "验收标准不能为空", trigger: "blur" },
            ],
            expect: [
              { required: true, message: "验收标准不能为空", trigger: "blur" },
            ],
          };
          break;
        default:
          return {
            number: [
              { required: true, message: "产品编号不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            type: [
              { required: true, message: "产品类型不能为空", trigger: "blur" },
            ],
          };
          break;
      }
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

    /** 打开对话框事件 */
    beforeOpen() {
      switch (this.operType) {
        case "update":
          this.getMethod(this.id).then((res) => {
            this.form = res.data;
          });
        default:
          this.form = {
            isauto: "Y",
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
