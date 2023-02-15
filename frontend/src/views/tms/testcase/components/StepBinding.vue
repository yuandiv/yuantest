<template>
    <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
        <el-card>
            <case-bind ref="caseBindRef" />
        </el-card>
        <template #footer>
            <div class="dialog-footer">
                <el-button type="primary" @click="submit">确定</el-button>
                <el-button @click='emit("close")'>取消</el-button>
            </div>
        </template>
    </y-dialog>
</template>
  
<script setup name="StepBinding">
import CaseBind from "@/views/sms/protocol/components/CaseBind"

const { proxy } = getCurrentInstance();

const emit = defineEmits(['submited', 'close'])

const step = ref({});

const props = defineProps({
    id: 1
})

/** 打开对话框事件 */
function open() {
    proxy.$refs.caseBindRef.showSelection = false
    proxy.$refs.caseBindRef.showToolBar = false
    proxy.$refs.caseBindRef.handleQuery({});
}

/** 提交按钮事件 */
function submit() {
    let binding = proxy.$refs.caseBindRef.currentRow
    console.log(binding)
    if (binding) {
        step.value = {
            id: props.id,
            step: binding.name,
            exp: binding.expect,
            binding: binding
        }
        proxy.$modal.msgSuccess("绑定成功");
        submited()
    } else {
        proxy.$modal.msgWarning("请先选中数据");
    }
};

/** submited事件 */
function submited() {
    emit('submited')
    emit('close')
}

/** Expose方法 */
defineExpose({
    step,
});
</script>