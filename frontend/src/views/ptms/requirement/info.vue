<template>
  <div class="app-container">
    <el-form
      v-loading="loading"
      ref="requirementRef"
      :model="form"
      :label-position="labelPosition"
      size="default"
      label-width="120px"
    >
      <el-collapse v-model="activeNames" accordion>
        <el-collapse-item title="基础信息" name="1">
          <el-row>
            <el-col :span="11">
              <el-form-item label="名称" prop="name">
                <el-input v-model="form.name" placeholder="请输入名称" />
              </el-form-item>
            </el-col>
            <el-col :span="2" class="text-center">
              <span class="text-gray-500" />
            </el-col>
            <el-col :span="11">
              <el-form-item label="负责人" prop="owner">
                <el-select
                  v-model="form.owner"
                  style="width: 100%"
                  placeholder="请选择负责人"
                  clearable
                >
                  <el-option
                    v-for="item in ownerList"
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
                  @focus="getRequirementList"
                  v-model="form.parent"
                  style="width: 100%"
                  placeholder="请选择父需求"
                  clearable
                >
                  <el-option
                    v-for="k in requirementList"
                    :key="k.id"
                    :label="k.name"
                    :value="k.id"
                  />
                </el-select>
              </el-form-item>
            </el-col>
          </el-row>
          <el-row>
            <el-col :span="24">
              <el-form-item label="描述" prop="desc">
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
        </el-collapse-item>
        <el-collapse-item title="关联信息" name="2">
          <el-row>
            <el-col :span="11">
              <el-form-item label="关联需求" prop="parent">
                <el-select
                  @focus="getRequirementList"
                  v-model="form.parent"
                  style="width: 100%"
                  placeholder="请选择关联需求"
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
            <el-col :span="2" class="text-center">
              <span class="text-gray-500" />
            </el-col>
            <el-col :span="11">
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
            <el-col :span="11">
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
            <el-col :span="2" class="text-center">
              <span class="text-gray-500" />
            </el-col>
            <el-col :span="11">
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
        </el-collapse-item>
      </el-collapse>
    </el-form>
  </div>
</template>

<script>
import {
  listRequirement,
  getRequirement,
  updateRequirement,
} from "@/api/ptms/requirement";
import { listUser } from "@/api/system/user";
import { listVersion } from "@/api/ptms/version";
import { listIterate } from "@/api/ptms/iterate";
import { listModule } from "@/api/ptms/module";

export default {
  name: "RequirementInfo",
  components: {},
  data() {
    const dicts = this.useDict("sys_normal_disable", "sys_priority_level");
    return {
      form: {},
      dicts: dicts,
      loading: true,
      labelPosition: "top",
      activeNames: "1",
      ownerList: [],
      moduleList: [],
      versionList: [],
      iterateList: [],
      testcaseList: [],
      requirementList: [],
    };
  },
  methods: {
    /** 查询列表 */
    getObject() {
      this.loading = true;
      getRequirement(this.$route.params.id).then((response) => {
        this.form = response.data;
        this.loading = false;
      });
    },

    /** 提交按钮 */
    updateObject() {
      this.$refs.requirementRef.validate((valid) => {
        if (valid) {
          updateRequirement(this.form).then((response) => {
            this.$modal.msgSuccess("修改成功");
            this.getObject();
          });
        }
      });
    },

    /** 获取负责人列表 */
    getOwnerList() {
      listUser().then((response) => {
        this.ownerList = response.data.rows;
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
    this.getOwnerList();
    this.getRequirementList();
    this.getObject();
  },
};
</script>
