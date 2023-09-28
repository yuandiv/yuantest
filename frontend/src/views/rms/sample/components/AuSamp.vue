<template>
  <y-dialog @open="open" @close="emit('close')" width="1000px" append-to-body>
    <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
      <el-row>
        <el-col :span="12">
          <el-form-item label="样本名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入样本名称" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="样本类型" prop="type">
            <y-select v-model="form.type" placeholder="请选择样本类型" :options="rms_sample_type" @change="handleTypeChange" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-form-item label="备注" prop="remark">
        <el-input v-model="form.remark" type="textarea" :rows="5" placeholder="请输入备注信息" />
      </el-form-item>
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

<script setup name="AuSamp">

const { proxy } = getCurrentInstance();
const { rms_sample_type } = proxy.useDict(
  "rms_sample_type"
);

const emit = defineEmits(["submited", "close"]);

const data = reactive({
  form: {},
  queryParams: {
    name: undefined,
    status: undefined,
    page: 1,
    limit: 10,
  },
  rules: {
    name: [{ required: true, message: "样本名称不能为空", trigger: "blur" }],
    type: [{ required: true, message: "样本类型不能为空", trigger: "blur" }],
  }
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
  id: { type: String, default: "" },
  operate: { type: String, default: "add" },
  getMethod: { type: Function, default: undefined },
  addMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 打开对话框事件 */
function open() {
  switch (props.operate) {
    case "update":
      props.getMethod(props.id).then((res) => {
        form.value = res.data;
      });
    default:
      reset();
  }
}

/** 重置Form方法 */
function reset() {
  form.value = {
    name: "",
    type: "0",
  };
  proxy.resetForm("addRef");
}

/** 提交按钮事件 */
function submit() {
  proxy.$refs.addRef.validate((valid) => {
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
