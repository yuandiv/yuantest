<template>
  <y-dialog @open="open" @close="emit('close')" width="1000px" append-to-body>
    <el-form
      ref="addRef"
      :model="form"
      :rules="rules"
      size="default"
      label-width="120px"
      v-loading="loading"
    >
      <el-row>
        <el-col :span="12">
          <el-form-item label="报告名称" prop="name">
            <el-input
              v-model="form.name"
              placeholder="请输入报告名称"
              clearable
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="负责人" prop="owner">
            <y-select
              v-model="form.owner"
              placeholder="请选择负责人"
              :optionsFunc="listUser"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="所属产品" prop="product">
            <y-select
              v-model="form.product"
              placeholder="请选择所属产品"
              :optionsFunc="listProduct"
              @change="changeProductOptions"
              :disabled="['update'].includes(props.operate)"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="测试计划" prop="testplan">
            <y-select
              v-model="form.testplan"
              placeholder="请选择测试计划"
              :optionsFunc="listTestPlan"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="开始时间" prop="start_time">
            <el-date-picker
              v-model="form.start_time"
              type="datetime"
              placeholder="请选择测试开始时间"
              style="width: 100%"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="结束时间" prop="end_time">
            <el-date-picker
              v-model="form.end_time"
              type="datetime"
              placeholder="请选择测试结束时间"
              style="width: 100%"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="参与人" prop="participants">
            <y-select
              v-model="form.participants"
              placeholder="请选择参与人"
              :optionsFunc="listUser"
              multiple
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="测试总结" prop="remark">
            <y-editor
              editorId="editorGenReport"
              v-model="form.remark"
              placeholder="请输入总结"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="标签" prop="tags">
            <y-tag
              :tags="form.tags"
              :closable="true"
              @update:tags="handleTagsUpdate"
            />
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确定</el-button>
        <el-button type="warning" @click="reset">重置</el-button>
        <el-button @click="emit('close')">取消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="AuReport">
import { listProduct } from "@/api/pms/product";
import { listTestPlan } from "@/api/tms/testplan";
import { listUser } from "@/api/sys/user";

const { proxy } = getCurrentInstance();
const emit = defineEmits(["submited", "close"]);

const loading = ref(false);

const data = reactive({
  form: {},
  queryParams: {
    product: undefined,
    testplan: undefined,
    name: undefined,
  },
  rules: {
    name: [{ required: true, message: "报告名称不能为空", trigger: "blur" }],
    product: [{ required: true, message: "所属产品不能为空", trigger: "blur" }],
    testplan: [
      { required: true, message: "测试计划不能为空", trigger: "blur" },
    ],
    owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
    participants: [
      { required: true, message: "参与人不能为空", trigger: "blur" },
    ],
    description: [{ required: true, message: "总结不能为空", trigger: "blur" }],
  },
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
  id: { type: String, default: "" },
  operate: { type: String, default: "add" },
  getMethod: { type: Function, default: undefined },
  addMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 获取选中的产品对象信息 */
function changeProductOptions(val) {
  queryParams.value.product = val;
  form.value.testplan = undefined;
}

/** 更新标签方法 */
function handleTagsUpdate(data) {
  form.value.tags = data;
}

/** 打开对话框事件 */
function open() {
  switch (props.operate) {
    case "update":
      loading.value = true;
      props.getMethod(props.id).then((res) => {
        form.value = res.data;
        queryParams.value.product = form.value.product.value;
        queryParams.value.testplan = form.value.testplan.value;
        loading.value = false;
      });
      break;
    default:
      reset();
      break;
  }
}

/** 重置Form方法 */
function reset() {
  form.value = {};
  proxy.resetForm("addRef");
}

/** 提交按钮事件 */
function submit() {
  proxy.$refs["addRef"].validate((valid) => {
    if (valid) {
      if (form.value.id != undefined) {
        props.updateMethod(form.value).then((res) => {
          proxy.$modal.msgSuccess("修改成功");
          submited();
        });
      } else {
        props.addMethod(form.value).then((res) => {
          proxy.$modal.msgSuccess("新增成功");
          submited();
        });
      }
    }
  });
}

/** submited事件 */
function submited() {
  emit("submited");
  emit("close");
}
</script>
