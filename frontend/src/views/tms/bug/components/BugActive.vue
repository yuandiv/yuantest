<template>
  <y-dialog @open="open" @close="emit('close')" width="1000px" append-to-body>
    <el-form
      ref="activeBugRef"
      :model="form"
      :rules="rules"
      size="default"
      label-width="120px"
    >
      <el-row>
        <el-col :span="12">
          <el-form-item label="开发接口人" prop="downer">
            <y-select
              v-model="form.downer"
              placeholder="请选择开发接口人"
              :optionsFunc="listUser"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="描述" prop="activation_desc">
            <el-input
              v-model="form.remark"
              type="textarea"
              :rows="5"
              placeholder="请输入描述信息"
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

<script setup name="BugActive">
const { proxy } = getCurrentInstance();
import { listUser } from "@/api/sys/user";

const emit = defineEmits(["submited", "close"]);

const data = reactive({
  form: {},
  rules: {
    downer: [
      { required: true, message: "开发接口人不能为空", trigger: "blur" },
    ],
  },
});

const { form, rules } = toRefs(data);

const props = defineProps({
  id: { type: String, default: "" },
  getMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 打开对话框事件 */
function open() {
  props.getMethod(props.id).then((res) => {
    form.value = res.data;
  });
}

/** 重置Form方法 */
function reset() {}

/** 提交按钮事件 */
function submit() {
  proxy.$refs["activeBugRef"].validate((valid) => {
    if (valid) {
      form.value.status = "activated"; // 将缺陷状态置为 “已激活”
      form.value.activations += 1; // 激活次数加1
      form.value.resolved_type = "";
      props.updateMethod(form.value).then((res) => {
        proxy.$modal.msgSuccess("激活成功");
        submited();
      });
    }
  });
}

/** submited事件 */
function submited() {
  emit("submited");
  emit("close");
}
</script>
