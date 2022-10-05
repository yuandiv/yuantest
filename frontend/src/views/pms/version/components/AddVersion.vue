<template>
  <el-dialog
    :title="title"
    @open="openDialog"
    width="800px"
    append-to-body
  >
    <el-form
      ref="addRef"
      :model="form"
      :rules="rules"
      :label-position="labelPosition"
      size="default"
      label-width="120px"
    >
      <el-row>
        <el-col :span="11" v-if="visibles.name">
          <el-form-item label="名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入名称" />
          </el-form-item>
        </el-col>
        <el-col :span="2" class="text-center">
          <span class="text-gray-500" />
        </el-col>
        <el-col :span="11" v-if="visibles.owner">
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
        <el-col :span="11" v-if="visibles.priority">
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
        <el-col :span="11" v-if="visibles.parent">
          <el-form-item label="父节点" prop="parent" >
            <el-select
              v-model="form.parent"
              style="width: 100%"
              placeholder="请选择父节点"
              clearable
            >
              <el-option
                v-for="k in parentList"
                :key="k.id"
                :label="k.name"
                :value="k.id"
              />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="11" v-if="visibles.dateRange">
                <el-form-item label="迭代周期" style="width:100%" >
                  <el-date-picker v-model="dateRange" value-format="YYYY-MM-DD" type="daterange" range-separator="-"
                    start-placeholder="开始日期" end-placeholder="结束日期"></el-date-picker>
                </el-form-item>
              </el-col>
      </el-row>
      <el-row v-if="visibles.desc">
        <el-col :span="24">
          <el-form-item label="描述" prop="desc" >
            <el-input
              v-model="form.desc"
              type="textarea"
              placeholder="请输入描述"
            ></el-input>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row v-if="visibles.remark">
        <el-col :span="24">
          <el-form-item label="备注" prop="remark" >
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
        <el-button type="primary" @click="$emit('submitForm')">确 定</el-button>
        <el-button @click="$emit('cancel')">取 消</el-button>
      </div>
    </template>
  </el-dialog>
</template>

<script>
export default {
  name: "AddItem",
  components: {},
  data() {
    return {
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