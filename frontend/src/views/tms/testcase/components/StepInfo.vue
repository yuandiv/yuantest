<template>
  <y-dialog
    @open="open"
    :title="form.step"
    @close="emit('close')"
    width="600px"
    append-to-body
  >
    <el-descriptions direction="vertical" :column="1" border>
      <el-descriptions-item label="步骤描述">
        {{ form.step }}
      </el-descriptions-item>
      <el-descriptions-item label="预期结果">
        {{ form.exp }}
      </el-descriptions-item>
    </el-descriptions>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="emit('close')">关闭</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="StepInfo">
const emit = defineEmits(["close"]);

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

const props = defineProps({
  step: {},
});

/** 打开对话框事件 */
function open() {
  form.value = props.step;
}
</script>
