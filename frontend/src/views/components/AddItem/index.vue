<template>
  <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
    <el-form ref="addRef" :model="form" :rules="rules" :label-position="labelPosition" size="default"
      label-width="120px">
      <keep-alive>
        <component :is="this.type" :form="form" :rules="rules"></component>
      </keep-alive>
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
import {
  getProduct,
  listProduct,
  addProduct,
  updateProduct,
} from "@/api/pms/product";
import {
  getVersion,
  listVersion,
  addVersion,
  updateVersion,
} from "@/api/pms/version";
import {
  getModule,
  listModule,
  addModule,
  updateModule,
} from "@/api/pms/module";
import {
  getRequirement,
  listRequirement,
  addRequirement,
  updateRequirement,
} from "@/api/pms/requirement";
import {
  listTestCase,
  getTestCase,
  delTestCase,
  addTestCase,
  updateTestCase,
} from "@/api/tms/testcase";
import { listUser } from "@/api/system/user";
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
    // const dicts = this.useDict(
    //   "sys_yes_no",
    //   "pms_product_type",
    //   "sys_priority_level",
    //   "sys_normal_disable",
    //   "pms_req_cfrom",
    //   "pms_req_type",
    //   "tms_tc_type",
    //   "tms_tc_stage"
    // );
    const queryParams = ref({
      nopaginate: true,
      name: undefined,
      product: undefined,
      version: undefined,
      module: undefined,
    });

    return {
      form: {},
      // dicts: dicts,
      // loadingPro: false,
      // loadingVer: false,
      // loadingMod: false,
      // loadingReq: false,
      // loadingOwner: false,
      // loadingPar: false,
      labelPosition: "top",
      reqsOptions: [],
      ownerOptions: [],
      moduleOptions: [],
      productOptions: [],
      parentOptions: [],
      versionOptions: [],
      queryParams: queryParams,
    };
  },
  props: {
    id: {
      type: Number,
      default: null,
    },
    open: {
      type: Boolean,
      default: false,
    },
    type: {
      type: String,
      default: "product",
    },
    title: {
      type: String,
      default: "",
    },
    operType: {
      type: String,
      default: "add",
    },
  },
  computed: {
    get() {
      switch (this.type) {
        case "version":
          return getVersion;
          break;
        case "module":
          return getModule;
          break;
        case "requirement":
          return getRequirement;
          break;
        case "testcase":
          return getTestCase;
          break;
        default:
          return getProduct;
          break;
      }
    },

    add() {
      switch (this.type) {
        case "version":
          return addVersion;
          break;
        case "module":
          return addModule;
          break;
        case "requirement":
          return addRequirement;
          break;
        case "testcase":
          return addTestCase;
          break;
        default:
          return addProduct;
          break;
      }
    },

    update() {
      switch (this.type) {
        case "version":
          return updateVersion;
          break;
        case "module":
          return updateModule;
          break;
        case "requirement":
          return updateRequirement;
          break;
        case "testcase":
          return updateTestCase;
          break;
        default:
          return updateProduct;
          break;
      }
    },

    list() {
      switch (this.type) {
        case "version":
          return listVersion;
          break;
        case "module":
          return listModule;
          break;
        case "requirement":
          return listRequirement;
          break;
        case "testcase":
          return listTestCase;
          break;
        default:
          return listProduct;
          break;
      }
    },

    rules() {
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
    afterSumbit() {
      this.$emit("afterSumbit");
    },

    beforeClose() {
      this.$emit("beforeClose");
    },

    /** 表单初始化更新 */
    init() {
      this.get(this.id).then((response) => {
        this.form = response.data;
        this.productOptions = this.initOptions(
          this.form.product,
          this.form.product_name
        );
        this.versionOptions = this.initOptions(
          this.form.version,
          this.form.version_name
        );
        this.moduleOptions = this.initOptions(
          this.form.module,
          this.form.module_name
        );
        this.ownerOptions = this.initOptions(
          this.form.owner,
          this.form.owner_name,
          "username"
        );
        this.parentOptions = this.initOptions(
          this.form.parent,
          this.form.parent_name
        );
        this.reqsOptions = this.initOptions(
          this.form.reqs,
          this.form.parent_name
        );
      });
    },

    /** 表单重置 */
    reset() {
      this.form = {
        isauto: "Y",
        status: "0",
        priority: "0",
      };
      this.resetForm("addRef");
    },

    /**表单信息变更 */
    change() {
      this.init();
    },

    /** 打开对话框事件 */
    beforeOpen() {
      switch (this.operType) {
        case "update":
          this.init();
        case "change":
          this.change();
        default:
          this.reset();
      }
    },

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
