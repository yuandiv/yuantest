<template>
  <el-dialog
    :title="title"
    v-model="open"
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
        <el-col :span="24">
          <el-form-item label="名称" prop="name" v-if="visibles.base.name">
            <el-input v-model="form.name" placeholder="请输入名称" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item
            label="所属产品"
            prop="product"
            v-if="visibles.base.product"
          >
            <el-select
              v-model="form.product"
              style="width: 100%"
              placeholder="请选择所属产品"
              clearable
            >
              <el-option
                v-for="item in product"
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
          <el-form-item
            @change="selectModeChange"
            label="工作项类型"
            prop="mode"
            v-if="visibles.base.mode"
          >
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="11">
          <el-form-item label="负责人" prop="owner" v-if="visibles.base.owner">
            <el-select
              v-model="form.owner"
              style="width: 100%"
              placeholder="请选择负责人"
              clearable
            >
              <el-option
                v-for="item in owner"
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
          <el-form-item
            label="优先级"
            prop="priory"
            v-if="visibles.base.priory"
          >
            <el-select
              v-model="form.priory"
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
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="描述" prop="desc" v-if="visibles.base.desc">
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
          <el-form-item label="备注" prop="remark" v-if="visibles.base.remark">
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
      form: {},
      labelPosition: "top",
    };
  },
  props: {
    open: {
      type: Boolean,
      default: false,
    },
    title: {
      type: String,
      default: "",
    },
    product: {
      type: Array,
      default: [],
    },
    owner: {
      type: Array,
      default: [],
    },
    rules: {
      type: Object,
      default: {},
    },
    dicts: {
      type: Object,
      default: {},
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
      this.form = {
        id: undefined,
        name: undefined,
        type: undefined,
        desc: undefined,
        remark: undefined,
      };
      this.resetForm("addRef");
    },
  },
  mounted() {},
};
</script>