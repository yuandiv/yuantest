<template>
  <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
    <el-form ref="addRequirementRef" :model="form" :rules="rules" :label-position="labelPosition" size="default"
      label-width="120px">
      <el-row>
        <el-col :span="11">
          <el-form-item label="所属产品" prop="product">
            <el-select :loading="loadingPro" @visible-change="getProductOptions" @change="changeProductOptions"
              v-model="form.product" style="width: 100%" placeholder="请选择所属产品" filterable clearable>
              <el-option v-for="item in productOptions" :key="item.id" :label="item.name" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11">
          <el-form-item label="所属版本" prop="module">
            <el-select :loading="loadingVer" @visible-change="getVersionOptions" @change="changeVersionOptions"
              v-model="form.version" style="width: 100%" placeholder="请选择所属模块" filterable clearable>
              <el-option v-for="item in versionOptions" :key="item.id" :label="item.name" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>

      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="所属模块" prop="module">
            <el-select :loading="loadingMod" @visible-change="getModuleOptions" @change="changeModuleOptions"
              v-model="form.module" style="width: 100%" placeholder="请选择所属模块" filterable clearable>
              <el-option v-for="item in moduleOptions" :key="item.id" :label="item.name" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11">
          <el-form-item label="需求名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入名称" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="负责人" prop="owner">
            <el-select :loading="loadingUser" @visible-change="getUserOptions" v-model="form.owner" style="width: 100%"
              placeholder="请选择负责人" filterable clearable>
              <el-option v-for="item in userOptions" :key="item.id" :label="item.username" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11">
          <el-form-item label="优先级" prop="priority">
            <el-select v-model="form.priority" style="width: 100%" placeholder="请选择优先级" clearable>
              <el-option v-for="dict in dicts['sys_priority_level']" :key="dict.value" :label="dict.label"
                :value="dict.value" />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="需求来源" prop="cfrom">
            <el-select v-model="form.cfrom" style="width: 100%" placeholder="请选择需求来源" clearable>
              <el-option v-for="dict in dicts['pms_req_cfrom']" :key="dict.value" :label="dict.label"
                :value="dict.value" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11">
          <el-form-item label="需求分类" prop="type">
            <el-select v-model="form.type" style="width: 100%" placeholder="请选择需求分类" clearable>
              <el-option v-for="dict in dicts['pms_req_type']" :key="dict.value" :label="dict.label"
                :value="dict.value" />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="父需求" prop="parent">
            <el-select :loading="loadingPar" @visible-change="getParentOptions" v-model="form.parent"
              style="width: 100%" placeholder="请选择父节点" filterable clearable>
              <el-option v-for="item in parentOptions" :key="item.id" :label="item.name" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11">
          <el-form-item label="状态" prop="status">
            <el-radio-group v-model="form.status">
              <el-radio v-for="dict in dicts['sys_normal_disable']" :key="dict.value" :label="dict.value">
                {{ dict.label }}
              </el-radio>
            </el-radio-group>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="需求描述" prop="desc">
            <el-input v-model="form.desc" type="textarea" placeholder="请输入描述"></el-input>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="验收标准" prop="criteria">
            <el-input v-model="form.criteria" type="textarea" placeholder="请输入标准"></el-input>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="备注" prop="remark">
            <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"></el-input>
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
import {
  listRequirement,
  getRequirement,
  addRequirement,
  updateRequirement,
} from "@/api/pms/requirement";
import { listProduct } from "@/api/pms/product";
import { listVersion } from "@/api/pms/version";
import { listModule } from "@/api/pms/module";
import { listUser } from "@/api/system/user";
import YDialog from '@/components/YDialog'

export default {
  name: "AddRequirement",
  components: { YDialog },
  data() {
    const dicts = this.useDict(
      "sys_priority_level",
      "sys_normal_disable",
      "pms_req_cfrom",
      "pms_req_type"
    );
    const queryParams = ref({
      nopaginate: true,
      name: undefined,
      product: undefined,
      version: undefined,
      module: undefined,
    });
    const rules = ref({
      product: [
        { required: true, message: "产品名称不能为空", trigger: "blur" },
      ],
      module: [
        { required: true, message: "模块名称不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
      owner: [
        { required: true, message: "负责人不能为空", trigger: "blur" },
      ],
      priority: [
        { required: true, message: "优先级不能为空", trigger: "blur" },
      ],
      desc: [{ required: true, message: "需求描述不能为空", trigger: "blur" }],
      criteria: [
        { required: true, message: "验收标准不能为空", trigger: "blur" },
      ],
    });
    return {
      form: {},
      rules: rules,
      dicts: dicts,
      loadingPro: false,
      loadingMod: false,
      loadingUser: false,
      loadingPar: false,
      loadingVer: false,
      labelPosition: "top",
      userOptions: [],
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
    title: {
      type: String,
      default: "",
    },
    operType: {
      type: String,
      default: "add",
    },
  },
  emits: ["afterSumbit", "beforeClose"],
  methods: {
    afterSumbit() {
      this.$emit("afterSumbit");
    },

    beforeClose() {
      this.$emit("beforeClose");
    },

    /** 表单重置 */
    reset() {
      this.form = {
        id: undefined,
        product: undefined,
        module: undefined,
        name: undefined,
        owner: undefined,
        status: "0",
        priority: undefined,
        parent: undefined,
        cfrom: undefined,
        type: undefined,
        desc: undefined,
        criteria: undefined,
        remark: undefined,
      };
      this.resetForm("addRequirementRef");
    },

    /** 表单初始化更新 */
    init() {
      getRequirement(this.id).then((response) => {
        this.form = response.data;
        if (this.form.product) {
          this.productOptions = [
            { id: this.form.product, name: this.form.product_name },
          ];
        }
        if (this.form.module) {
          this.moduleOptions = [
            { id: this.form.module, name: this.form.module_name },
          ];
        }
        if (this.form.owner) {
          this.userOptions = [
            { id: this.form.owner, username: this.form.owner_name },
          ];
        }
        if (this.form.parent) {
          this.parentOptions = [
            { id: this.form.parent, name: this.form.parent_name },
          ];
        }
      });
    },

    /** 获取产品列表 */
    getProductOptions(val) {
      if (val) {
        this.loadingPro = true;
        listProduct(this.queryParams).then((response) => {
          this.productOptions = response.data;
          this.loadingPro = false;
        });
      }
    },

    /** 获取选中的产品对象信息 */
    changeProductOptions(val) {
      this.queryParams.product = val;
      this.form.module = undefined;
      this.form.parent = undefined;
    },

    /** 获取版本列表 */
    getVersionOptions(val) {
      if (val) {
        this.loadingVer = true;
        listVersion(this.queryParams).then((response) => {
          this.versionOptions = response.data;
          this.loadingVer = false;
        });
      }
    },

    /** 获取选中的版本对象信息 */
    changeVersionOptions(val) {
      this.queryParams.version = val;
      this.form.module = undefined;
      this.form.parent = undefined;
    },

    /** 获取模块列表 */
    getModuleOptions(val) {
      if (val) {
        this.loadingMod = true;
        listModule(this.queryParams).then((response) => {
          this.loadingMod = false;
          this.moduleOptions = response.data;
        });
      }
    },

    /** 获取选中的模块对象信息 */
    changeModuleOptions(val) {
      this.queryParams.module = val;
      this.form.parent = undefined;
    },

    /** 获取用户列表 */
    getUserOptions(val) {
      if (val) {
        this.loadingUser = true;
        listUser(this.queryParams).then((response) => {
          this.loadingUser = false;
          this.userOptions = response.data;
        });
      }
    },

    /** 获取需求列表 */
    getParentOptions(val) {
      if (val) {
        this.loadingPar = true;
        listRequirement(this.queryParams).then((response) => {
          this.loadingPar = false;
          this.parentOptions = response.data;
        });
      }
    },

    /** 打开对话框事件 */
    beforeOpen() {
      switch (this.operType) {
        case "update":
          this.init();
        default:
          this.reset();
      }
    },

    /** 提交按钮事件 */
    submit() {
      this.$refs.addRequirementRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            updateRequirement(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.afterSumbit();
            });
          } else {
            addRequirement(this.form).then((response) => {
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