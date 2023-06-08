<template>
    <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
        <el-card>
            <keep-alive>
                <component :is='currentComp' ref="caseBindRef" />
            </keep-alive>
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
import ProtocolFieldBind from "@/views/sms/protocol/components/ProtocolFieldBind"
import PacketFieldBind from "@/views/sms/packet/components/PacketFieldBind"

const { proxy } = getCurrentInstance();

const emit = defineEmits(['submited', 'close'])

const step = ref({});
const currentComp = computed(() => {
    return ['11'].includes(props.type) ? PacketFieldBind : ProtocolFieldBind
})

const props = defineProps({
    id: 1,
    type: '0'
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
    if (binding) {
        step.value = {
            id: props.id,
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