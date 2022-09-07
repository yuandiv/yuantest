<template>
  <el-dialog :title="title" v-model="open" width="800px" append-to-body>
    <el-form
      ref="requirementRef"
      :model="form"
      :rules="rules"
      label-width="120px"
    >
      <el-row>
        <el-col :span="24">
          <el-form-item label="名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入名称" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="所属产品" prop="name">
            <el-select
              v-model="form.type"
              placeholder="请选择所属产品"
              clearable
            >
              <el-option
                v-for="dict in ptms_product_type"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="工作项类型" prop="type">
            <el-select
              v-model="form.type"
              placeholder="请选择工作项类型"
              clearable
            >
              <el-option
                v-for="dict in ptms_product_type"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="责任人" prop="type">
            <el-select v-model="form.type" placeholder="请选择责任人" clearable>
              <el-option
                v-for="dict in ptms_product_type"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="优先级" prop="type">
            <el-select v-model="form.type" placeholder="请选择优先级" clearable>
              <el-option
                v-for="dict in ptms_product_type"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>

      <el-form-item label="描述" prop="desc">
        <el-input
          v-model="form.desc"
          type="textarea"
          placeholder="请输入描述"
        ></el-input>
      </el-form-item>

      <el-form-item label="备注" prop="remark">
        <el-input
          v-model="form.remark"
          type="textarea"
          placeholder="请输入内容"
        ></el-input>
      </el-form-item>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </template>
  </el-dialog>
</template>


<script setup name="Requirement">
const { proxy } = getCurrentInstance();
const { ptms_product_type, sys_normal_disable } = proxy.useDict(
  "ptms_product_type",
  "sys_normal_disable"
);

const requirementList = ref([]);
const open = ref(false);
const title = ref("");

const data = reactive({
  form: {},
  queryParams: {
    page: 1,
    limit: 10,
    name: undefined,
    status: undefined,
  },
  rules: {
    name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
    type: [{ required: true, message: "需求类型不能为空", trigger: "blur" }],
  },
});

const { queryParams, form, rules } = toRefs(data);

</script>