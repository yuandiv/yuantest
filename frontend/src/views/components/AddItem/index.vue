<template>
    <y-dialog :title="title" @open='emit("open")' width="800px" append-to-body>
        <template #footer>
            <div class="dialog-footer">
                <el-button type="primary" @click='emit("submit")'>确定</el-button>
                <el-button type="warning" @click='emit("reset")'>重置</el-button>
                <el-button @click='emit("close")'>取消</el-button>
            </div>
        </template>
    </y-dialog>
</template>
  
<script setup name="AddItem">
const { proxy } = getCurrentInstance();
const emit = defineEmits(['open', 'submit', 'reset', 'close'])

const props = defineProps({
    title: { type: String, default: "" }
})
</script>
  