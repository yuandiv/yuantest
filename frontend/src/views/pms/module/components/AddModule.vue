<template>
  <el-dialog :title="title" @open="openDialog" width="800px" append-to-body>
    <el-form
      ref="addRef"
      :model="form"
      :rules="rules"
      :label-position="labelPosition"
      :fullscreen="fullscreen"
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
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="负责人" prop="owner">
            <el-select
              @focus="getUserList"
              v-model="form.owner"
              style="width: 100%"
              placeholder="请选择负责人"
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
        <el-button type="primary" @click="$emit('submit')">确 定</el-button>
        <el-button @click="$emit('cancel')">取 消</el-button>
      </div>
    </template>
  </el-dialog>
</template>

<script>
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";
import { listUser } from "@/api/system/user";
export default {
  name: "AddModule",
  components: {},
  data() {
    const dicts = {}
    const rules = ref({
      product: [
        { required: true, message: "产品名称不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "模块名称不能为空", trigger: "blur" }],
    });
    return {
      rules: rules,
      dicts: dicts,
      labelPosition: "top",
      fullscreen: true,
      userList: [],
      productList: [],
      parentList: [],
    };
  },
  props: {
    form: {
      type: Object,
      default: {},
    },
    title: {
      type: String,
      default: "",
    },
  },
  emits: ["submit", "cancel"],
  methods: {
    /** 表单验证 */
    validate(callback) {
      this.$refs.addRef.validate((valid) => {
        callback(valid);
      });
    },
    /** 表单重置 */
    openDialog() {
      this.resetForm("addRef");
    },

    /** 获取产品列表 */
    getProductList() {
      listProduct().then((response) => {
        this.productList = response.data.rows;
      });
    },

    /** 获取用户列表 */
    getUserList() {
      listUser().then((response) => {
        this.userList = response.data.rows;
      });
    },

    /** 获取模块列表 */
    getParentList() {
      listModule().then((response) => {
        this.parentList = response.data.rows;
      });
    },
  },
};
</script>