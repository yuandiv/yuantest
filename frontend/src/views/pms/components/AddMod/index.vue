<template>
  <!-- <el-dialog
    v-model="open"
    :title="title"
    @open="dialogOpen"
    :before-close="beforeClose"
    width="800px"
    append-to-body
  >
    <el-form
      ref="addModuleRef"
      :model="form"
      :rules="rules"
      :label-position="labelPosition"
      size="default"
      label-width="120px"
    >
      <el-row>
        <el-col :span="11">
          <el-form-item label="所属产品" prop="product">
            <el-select
              :loading="loadingPro"
              @visible-change="getProductOptions"
              @change="changeProductOption"
              v-model="form.product"
              style="width: 100%"
              placeholder="请选择所属产品"
              filterable
              clearable
            >
              <el-option
                v-for="item in productOptions"
                :key="item.id"
                :label="item.name"
                :value="item.id"
              />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11">
          <el-form-item label="模块名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入名称" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="优先级" prop="priority">
            <el-select
              v-model="form.priority"
              style="width: 100%"
              placeholder="请选择优先级"
              clearable
            >
              <el-option
                v-for="dict in dicts['sys_priority_level']"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11">
          <el-form-item label="父模块" prop="parent">
            <el-select
              :loading="loadingPar"
              @visible-change="getParentOptions"
              v-model="form.parent"
              style="width: 100%"
              placeholder="请选择父节点"
              filterable
              clearable
            >
              <el-option
                v-for="item in parentOptions"
                :key="item.id"
                :label="item.name"
                :value="item.id"
              />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="负责人" prop="owner">
            <el-select
              :loading="loadingUser"
              @visible-change="getUserOptions"
              v-model="form.owner"
              style="width: 100%"
              placeholder="请选择负责人"
              filterable
              clearable
            >
              <el-option
                v-for="item in userOptions"
                :key="item.id"
                :label="item.username"
                :value="item.id"
              />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11">
          <el-form-item label="状态" prop="status">
            <el-radio-group v-model="form.status">
              <el-radio
                v-for="dict in dicts['sys_normal_disable']"
                :key="dict.value"
                :label="dict.value"
                >{{ dict.label }}
              </el-radio>
            </el-radio-group>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="模块描述" prop="desc">
            <el-input
              v-model="form.desc"
              type="textarea"
              placeholder="请输入描述"
            ></el-input>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="备注" prop="remark">
            <el-input
              v-model="form.remark"
              type="textarea"
              placeholder="请输入内容"
            ></el-input>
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
  </el-dialog> -->
  <add-dialog :open="open" :title="title" @dialogOpen="dialogOpen" @beforeClose="beforeClose">
    <el-row>
      <el-col :span="11">
        <el-form-item label="所属产品" prop="product">
          <el-select :loading="loadingPro" @visible-change="getProductOptions" @change="changeProductOption"
            v-model="form.product" style="width: 100%" placeholder="请选择所属产品" filterable clearable>
            <el-option v-for="item in productOptions" :key="item.id" :label="item.name" :value="item.id" />
          </el-select>
        </el-form-item>
      </el-col>
      <el-col :span="2" class="text-center">
        <span class="text-gray-500" />
      </el-col>
      <el-col :span="11">
        <el-form-item label="模块名称" prop="name">
          <el-input v-model="form.name" placeholder="请输入名称" />
        </el-form-item>
      </el-col>
    </el-row>
    <el-row>
      <el-col :span="11">
        <el-form-item label="优先级" prop="priority">
          <el-select v-model="form.priority" style="width: 100%" placeholder="请选择优先级" clearable>
            <el-option v-for="dict in dicts['sys_priority_level']" :key="dict.value" :label="dict.label"
              :value="dict.value" />
          </el-select>
        </el-form-item>
      </el-col>
      <el-col :span="2" class="text-center">
        <span class="text-gray-500" />
      </el-col>
      <el-col :span="11">
        <el-form-item label="父模块" prop="parent">
          <el-select :loading="loadingPar" @visible-change="getParentOptions" v-model="form.parent" style="width: 100%"
            placeholder="请选择父节点" filterable clearable>
            <el-option v-for="item in parentOptions" :key="item.id" :label="item.name" :value="item.id" />
          </el-select>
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
        <el-form-item label="状态" prop="status">
          <el-radio-group v-model="form.status">
            <el-radio v-for="dict in dicts['sys_normal_disable']" :key="dict.value" :label="dict.value">{{ dict.label }}
            </el-radio>
          </el-radio-group>
        </el-form-item>
      </el-col>
    </el-row>
    <el-row>
      <el-col :span="24">
        <el-form-item label="模块描述" prop="desc">
          <el-input v-model="form.desc" type="textarea" placeholder="请输入描述"></el-input>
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
  </add-dialog>
</template>

<script>
import {
  listModule,
  getModule,
  addModule,
  updateModule,
} from "@/api/pms/module";
import { listProduct } from "@/api/pms/product";
import { listUser } from "@/api/system/user";
import AddDialog from '../AddDialog'

export default {
  name: "AddModule",
  components: { AddDialog },
  data() {
    const dicts = this.useDict("sys_normal_disable", "sys_priority_level");
    const queryParams = ref({
      nopaginate: true,
      name: undefined,
      product: undefined,
    });
    const rules = ref({
      product: [
        { required: true, message: "产品名称不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "模块名称不能为空", trigger: "blur" }],
    });
    return {
      form: {},
      rules: rules,
      dicts: dicts,
      loadingPro: false,
      loadingUser: false,
      loadingPar: false,
      labelPosition: "top",
      userOptions: [],
      moduleOptions: [],
      productOptions: [],
      parentOptions: [],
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
        name: undefined,
        owner: undefined,
        priority: undefined,
        status: "0",
        parent: undefined,
        desc: undefined,
        remark: undefined,
      };
      this.resetForm("addModuleRef");
    },

    /** 表单初始化更新 */
    init() {
      getModule(this.id).then((response) => {
        this.form = response.data;
        if (this.form.product) {
          this.productOptions = [
            { id: this.form.product, name: this.form.product_name },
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
    changeProductOption(val) {
      this.queryParams.product = val;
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
        listModule(this.queryParams).then((response) => {
          this.loadingPar = false;
          this.parentOptions = response.data;
        });
      }
    },

    /** 打开对话框事件 */
    dialogOpen() {
      switch (this.operType) {
        case "update":
          this.init();
        default:
          this.reset();
      }
    },

    /** 提交按钮事件 */
    submit() {
      this.$refs.addModuleRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            updateModule(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.afterSumbit();
            });
          } else {
            addModule(this.form).then((response) => {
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