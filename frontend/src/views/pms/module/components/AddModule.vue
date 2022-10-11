<template>
  <el-dialog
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
              @focus="getProductList"
              v-model="form.product"
              style="width: 100%"
              placeholder="请选择所属产品"
              clearable
            >
              <el-option
                v-for="item in productList"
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
              @focus="getParentList"
              v-model="form.parent"
              style="width: 100%"
              placeholder="请选择父节点"
              clearable
            >
              <el-option
                v-for="item in parentList"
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
          <el-form-item label="评审人" prop="owner">
            <el-select
              @focus="getUserList"
              v-model="form.owner"
              style="width: 100%"
              placeholder="请选择评审人"
              clearable
            >
              <el-option
                v-for="item in userList"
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
  </el-dialog>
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

export default {
  name: "AddModule",
  components: {},
  data() {
    const dicts = this.useDict("sys_normal_disable", "sys_priority_level");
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
      labelPosition: "top",
      userList: [],
      moduleList: [],
      productList: [],
      parentList: [],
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

    /** 获取产品列表 */
    getProductList() {
      listProduct().then((response) => {
        this.productList = response.data;
      });
    },

    /** 获取模块列表 */
    getModuleList() {
      listModule().then((response) => {
        this.moduleList = response.data;
      });
    },

    /** 获取用户列表 */
    getUserList() {
      listUser().then((response) => {
        this.userList = response.data;
      });
    },

    /** 获取模块列表 */
    getParentList() {
      listModule().then((response) => {
        this.parentList = response.data;
      });
    },

    /** 打开对话框事件 */
    dialogOpen() {
      switch (this.operType) {
        case "update":
          getModule(this.id).then((response) => {
            this.form = response.data;
            this.productList = [
              { id: this.form.product, name: this.form.product_name },
            ];
            this.userList = [
              { id: this.form.owner, username: this.form.owner_name },
            ];
            this.parentList = [
              { id: this.form.parent, name: this.form.parent_name },
            ];
          });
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