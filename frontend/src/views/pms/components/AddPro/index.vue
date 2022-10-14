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
      ref="addProductRef"
      :model="form"
      :rules="rules"
      :label-position="labelPosition"
      size="default"
      label-width="120px"
    >
      <el-row>
        <el-col :span="11">
          <el-form-item label="产品名称" prop="name">
            <el-input
              v-model="form.name"
              placeholder="请输入产品名称"
              clearable
            />
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11">
          <el-form-item label="产品编号" prop="number">
            <el-input
              v-model="form.number"
              placeholder="请输入产品编号"
              clearable
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="产品类型" prop="type">
            <el-select
              v-model="form.type"
              style="width: 100%"
              placeholder="请选择产品类型"
              filterable
              clearable
            >
              <el-option
                v-for="dict in dicts['pms_product_type']"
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
        <el-col :span="24">
          <el-form-item label="产品描述" prop="desc">
            <el-input
              v-model="form.desc"
              type="textarea"
              placeholder="请输入产品描述"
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
import { getProduct, addProduct, updateProduct } from "@/api/pms/product";
import { listUser } from "@/api/system/user";

export default {
  name: "AddProduct",
  components: {},
  data() {
    const dicts = this.useDict("pms_product_type");
    const queryParams = ref({
      nopaginate: true,
      page: 1,
      limit: 10,
      name: undefined,
      number: undefined,
      status: undefined,
    });
    const rules = ref({
      number: [
        { required: true, message: "产品编号不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "产品名称不能为空", trigger: "blur" }],
      type: [{ required: true, message: "产品类型不能为空", trigger: "blur" }],
    });
    return {
      form: {},
      rules: rules,
      dicts: dicts,
      loadingUser: false,
      labelPosition: "top",
      userOptions: [],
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
        name: undefined,
        number: undefined,
        owner: undefined,
        type: undefined,
        desc: undefined,
        remark: undefined,
      };
      this.resetForm("addProductRef");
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

    /** 打开对话框事件 */
    dialogOpen() {
      switch (this.operType) {
        case "update":
          getProduct(this.id).then((response) => {
            this.form = response.data;
            this.userOptions = [
              { id: this.form.reviewer, username: this.form.reviewer_name },
            ];
          });
        default:
          this.reset();
      }
    },

    /** 提交按钮事件 */
    submit() {
      this.$refs.addProductRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            updateProduct(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.afterSumbit();
            });
          } else {
            addProduct(this.form).then((response) => {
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