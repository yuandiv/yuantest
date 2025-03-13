<template>
  <y-dialog @close="emit('close')" width="1000px" append-to-body>
    <el-form
      ref="pendingBugRef"
      :model="form"
      :rules="rules"
      size="default"
      label-width="120px"
      label-position="top"
    >
      <el-row>
        <el-col>
          <el-form-item prop="description">
            <el-input
              v-model="form.description"
              type="textarea"
              :rows="5"
              placeholder="请输入挂起原因"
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

<script setup name="BugPending">
import { addBugOperate } from "@/api/tms/bug/operate";

const { proxy } = getCurrentInstance();

const emit = defineEmits(["submited", "close"]);

const data = reactive({
  form: {},
  rules: {
    description: [
      { required: true, message: "挂起原因不能为空", trigger: "blur" },
    ],
  },
});

const { form, rules } = toRefs(data);

const props = defineProps({
  id: { type: String, default: undefined },
  getMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 重置Form方法 */
function reset() {
  form.value = {
    description: "",
  };
}

/** 提交按钮事件 */
const submit = async () => {
  try {
    await proxy.$refs["pendingBugRef"].validate();
    const bug = await props.getMethod(props.id);
    await props.updateMethod({
      ...bug.data,
      status: "pending",
    });
    await addBugOperate({
      bug: props.id,
      operation: "SUSPEND",
      description: form.value.description,
    });
    proxy.$modal.msgSuccess("操作成功");
    submited();
  } catch (error) {
    console.error("操作失败:", error);
  }
};

/** submited事件 */
function submited() {
  emit("submited");
  emit("close");
}
</script>
