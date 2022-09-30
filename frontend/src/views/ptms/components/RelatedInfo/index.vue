<template>
  <div>
    <el-form
      ref="relatedInfoRef"
      :model="form"
      :rules="rules"
      :label-position="labelPosition"
      size="default"
      label-width="120px"
    >
      <el-row>
        <el-col :span="24">
          <el-form-item label="关联需求" prop="requirement">
            <el-select
              @focus="getRequirementList"
              v-model="form.requirement"
              style="width: 100%"
              placeholder="请选择关联需求"
              clearable
              multiple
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
              multiple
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
              multiple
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
              @focus="getInterateList"
              v-model="form.iterate"
              style="width: 100%"
              placeholder="请选择关联迭代"
              clearable
              multiple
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
              @focus="getTestCaseList"
              v-model="form.testcase"
              style="width: 100%"
              placeholder="请选择关联用例"
              clearable
              multiple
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
      <el-button type="primary" @click="$emit('submitForm')">保 存</el-button>
    </div>
  </div>
</template>
  <script>
import { listRequirement } from "@/api/ptms/requirement";
import { listVersion } from "@/api/ptms/version";
import { listIterate } from "@/api/ptms/iterate";
import { listModule } from "@/api/ptms/module";
export default {
  name: "BaseInfo",
  components: {},
  data() {
    return {
      moduleList: [],
      versionList: [],
      iterateList: [],
      testcaseList: [],
      requirementList: [],
      labelPosition: "top",
    };
  },
  props: {
    form: {
      type: Object,
      default: {},
    },
    visibles: {
      type: Object,
      default: {},
    },
    parentList: {
      type: Array,
      default: [],
    },
  },
  emits: ["submitForm"],
  methods: {
    /** 表单验证 */
    validate(callback) {
      this.$refs.relatedInfoRef.validate((valid) => {
        callback(valid);
      });
    },

    /** 获取需求列表 */
    getRequirementList() {
      listRequirement().then((response) => {
        this.requirementList = response.data.rows;
      });
    },

    /** 获取模块列表 */
    getModuleList() {
      listModule().then((response) => {
        this.moduleList = response.data.rows;
      });
    },

    /** 获取版本列表 */
    getVersionList() {
      listVersion().then((response) => {
        this.versionList = response.data.rows;
      });
    },

    /** 获取迭代列表 */
    getIterateList() {
      listIterate().then((response) => {
        this.iterateList = response.data.rows;
      });
    },
  },
  mounted() {
    this.getRequirementList();
  },
};
</script>