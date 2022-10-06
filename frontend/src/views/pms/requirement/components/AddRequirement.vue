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
              v-model="form.product_name"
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
          <el-form-item label="所属模块" prop="module">
            <el-select
              @focus="getModuleList"
              v-model="form.module_name"
              style="width: 100%"
              placeholder="请选择所属模块"
              clearable
            >
              <el-option
                v-for="item in moduleList"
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
          <el-form-item label="需求名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入名称" />
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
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
          <el-form-item label="父需求" prop="parent">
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
          <el-form-item label="需求来源" prop="product">
            <el-select
              v-model="form.product"
              style="width: 100%"
              placeholder="请选择需求来源"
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
          <el-form-item label="需求分类" prop="module">
            <el-select
              v-model="form.module"
              style="width: 100%"
              placeholder="请选择需求分类"
              clearable
            >
              <el-option
                v-for="item in moduleList"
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
          <el-form-item label="需求描述" prop="desc">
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
          <el-form-item label="验收标准" prop="criteria">
            <el-input
              v-model="form.criteria"
              type="textarea"
              placeholder="请输入标准"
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
import { listRequirement } from "@/api/pms/requirement";
import { listUser } from "@/api/system/user";
export default {
  name: "AddRequirement",
  components: {},
  data() {
    const dicts = this.useDict("sys_normal_disable", "sys_priority_level");
    const rules = ref({
      product: [
        { required: true, message: "产品名称不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
      owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
      priority: [
        { required: true, message: "优先级不能为空", trigger: "blur" },
      ],
      desc: [{ required: true, message: "需求描述不能为空", trigger: "blur" }],
      criteria: [
        { required: true, message: "验收标准不能为空", trigger: "blur" },
      ],
    });
    return {
      rules: rules,
      dicts: dicts,
      labelPosition: "top",
      fullscreen: true,
      userList: [],
      moduleList: [],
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

    /** 获取模块列表 */
    getModuleList() {
      listModule().then((response) => {
        this.moduleList = response.data.rows;
      });
    },

    /** 获取用户列表 */
    getUserList() {
      listUser().then((response) => {
        this.userList = response.data.rows;
      });
    },

    /** 获取需求列表 */
    getParentList() {
      listRequirement().then((response) => {
        this.parentList = response.data.rows;
      });
    },
  },
};
</script>