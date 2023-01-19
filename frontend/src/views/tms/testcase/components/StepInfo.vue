<template>
    <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
        <el-descriptions direction="vertical" :column="1" border>
            <el-descriptions-item label="步骤描述">{{
                    form.step
            }}</el-descriptions-item>
            <el-descriptions-item label="协议名称">{{
                    form.proto
            }}</el-descriptions-item>
            <el-descriptions-item label="字段名称">{{
                    form.field
            }}</el-descriptions-item>
            <el-descriptions-item label="数据文件">{{
                    form.pcap
            }}</el-descriptions-item>
            <el-descriptions-item label="规则文件">
                {{ form.rule }}
            </el-descriptions-item>
            <el-descriptions-item label="期望值">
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
    
<script setup name="AuStep">

const emit = defineEmits(['close'])

const data = reactive({
    form: {}
});

const { form } = toRefs(data);

const props = defineProps({
    step: {},
});

/** 打开对话框事件 */
function open() {
    form.value = props.step
}
</script>