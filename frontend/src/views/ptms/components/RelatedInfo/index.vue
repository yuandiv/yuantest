<template>
  <div>
    <el-form
      ref="addRef"
      :model="form"
      :rules="rules"
      :label-position="labelPosition"
      size="default"
      label-width="120px"
    >
      <el-row>
        <el-col :span="24">
            <el-form-item label="关联需求" prop="parent">
            <el-select
              @focus="getRequirementList"
              v-model="form.parent"
              style="width: 100%"
              placeholder="请选择关联模块"
              clearable
            >
              <el-option
                v-for="item in requirementList"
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
          <el-form-item label="关联模块" prop="module">
            <el-select
              @focus="getModuleList"
              v-model="form.module"
              style="width: 100%"
              placeholder="请选择关联模块"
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
          <el-form-item label="关联版本" prop="version">
            <el-select
              @focus="getVersionList"
              v-model="form.version"
              style="width: 100%"
              placeholder="请选择关联版本"
              clearable
            >
              <el-option
                v-for="item in versionList"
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
          <el-form-item label="关联迭代" prop="interate">
            <el-select
              @focus="getIterateList"
              v-model="form.iterate"
              style="width: 100%"
              placeholder="请选择关联迭代"
              clearable
            >
              <el-option
                v-for="item in iterateList"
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
          <el-form-item label="关联用例" prop="testcase">
            <el-select
              v-model="form.testcase"
              style="width: 100%"
              placeholder="请选择关联用例"
              clearable
            >
              <el-option
                v-for="item in testcaseList"
                :key="item.id"
                :label="item.name"
                :value="item.id"
              />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <div style="display: flex; justify-content: center; align-items: center">
      <el-button type="primary" @click="$emit('submitForm')">确 定</el-button>
      <el-button @click="$emit('cancel')">取 消</el-button>
    </div>
  </div>
</template>
  <script>
export default {
  name: "BaseInfo",
  components: {},
  data() {
    return {
      form: {},
      labelPosition: "top",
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
    rules: {
      type: Object,
      default: {},
    },
    dicts: {
      type: Object,
      default: {},
    },
    visibles: {
      type: Object,
      default: {},
    },
    ownerList: {
      type: Array,
      default: [],
    },
    parentList: {
      type: Array,
      default: [],
    },
  },
  emits: ["submitForm", "cancel"],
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
  },
};
</script>