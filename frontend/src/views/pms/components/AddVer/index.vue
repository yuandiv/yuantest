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
      ref="addVersionRef"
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
          <el-form-item label="名称/编号" prop="name">
            <el-input v-model="form.name" placeholder="请输入名称/编号" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="父版本" prop="parent">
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
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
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
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="源码地址" prop="source">
            <el-input
              v-model="form.source"
              placeholder="请输入源代码库地址，如SVN、GIT仓库地址"
            />
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11">
          <el-form-item label="下载地址" prop="download">
            <el-input
              v-model="form.download"
              placeholder="请输入版本下载地址"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="版本描述" prop="desc">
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
  listVersion,
  getVersion,
  addVersion,
  updateVersion,
} from "@/api/pms/version";
import { listProduct } from "@/api/pms/product";
import { listUser } from "@/api/system/user";

export default {
  name: "AddVersion",
  components: {},
  data() {
    const dicts = this.useDict();
    const queryParams = ref({
      nopaginate: true,
      name: undefined,
      product: undefined,
    });
    const rules = ref({
      product: [
        { required: true, message: "产品名称不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "版本名称不能为空", trigger: "blur" }],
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
        parent: undefined,
        desc: undefined,
        remark: undefined,
      };
      this.resetForm("addVersionRef");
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

    /** 获取版本列表 */
    getParentOptions(val) {
      if (val) {
        this.loadingPar = true;
        listVersion(this.queryParams).then((response) => {
          this.loadingPar = false;
          this.parentOptions = response.data;
        });
      }
    },

    /** 打开对话框事件 */
    dialogOpen() {
      switch (this.operType) {
        case "update":
          getVersion(this.id).then((response) => {
            this.form = response.data;
            this.productOptions = [
              { id: this.form.product, name: this.form.product_name },
            ];
            this.userOptions = [
              { id: this.form.owner, username: this.form.owner_name },
            ];
            this.parentOptions = [
              { id: this.form.parent, name: this.form.parent_name },
            ];
          });
        default:
          this.reset();
      }
    },

    /** 提交按钮事件 */
    submit() {
      this.$refs.addVersionRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            updateVersion(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.afterSumbit();
            });
          } else {
            addVersion(this.form).then((response) => {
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