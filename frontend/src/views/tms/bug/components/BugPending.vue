<template>
  <y-dialog @open="open" @close="emit('close')" width="1000px" append-to-body>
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
          <el-form-item prop="pending_description">
            <el-input
              v-model="form.remark"
              type="textarea"
              :rows="5"
              placeholder="请输入挂起信息"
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
const { proxy } = getCurrentInstance();

const emit = defineEmits(["submited", "close"]);

const data = reactive({
  form: {},
  rules: {},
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
  proxy.$refs["pendingBugRef"].validate((valid) => {
    if (valid) {
      form.value.status = "pending"; // 将缺陷状态置为 “已挂起”
      props.updateMethod(form.value).then((res) => {
        proxy.$modal.msgSuccess("关闭成功");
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
