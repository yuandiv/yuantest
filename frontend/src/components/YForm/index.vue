<script setup name="YForm">
import Com from "./components/Com";

const emit = defineEmits(['submited', 'close'])
const { proxy } = getCurrentInstance();

const props = defineProps({
    id: { type: String, default: undefined },
    // 表单处理操作类型
    operType: { type: String, default: 'add' },
    // 生成布局结构数组
    schema: { type: Array, default: [] },
    // 表单验证规则
    rules: { type: Object, default: {} },
    // 表单重置项配置
    reset: { type: Object, default: {} },
    // 后台对象查询接口
    getMethod: { type: Function, default: undefined },
    // 后台对象新增接口
    addMethod: { type: Function, default: undefined },
    // 后台对象更新接口
    updateMethod: { type: Function, default: undefined },
});

const data = reactive({
    model: {}
})
const { model } = toRefs(data);

/** 打开对话框事件 */
function open() {
    switch (props.operType) {
        case "update":
            props.getMethod(props.id).then((res) => {
                model.value = res.data;
            });
        default:
            reset();
    }
}

/** 重置Form方法 */
function reset() {
    model.value = props.reset;
    proxy.resetForm('formRef')
}

/** 提交按钮事件 */
function submit() {
    proxy.$refs['formRef'].validate((valid) => {
        if (valid) {
            if (model.value.id != undefined) {
                props.updateMethod(model.value).then((res) => {
                    proxy.$modal.msgSuccess("修改成功");
                    submited();
                });
            } else {
                props.addMethod(model.value).then((res) => {
                    proxy.$modal.msgSuccess("新增成功");
                    submited();
                });
            }
        }
    });
};

/** submited事件 */
function submited() {
    emit('submited')
    emit('close')
}

defineExpose({
    model
})

</script>
<template>
    <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
        <el-form ref="formRef" :model="model" :rules="rules" label-position="right" size="default" label-width="120px">
            <el-row v-for="row in schema">
                <el-col :span="(24 / row.length)" v-for="col in row">
                    <el-form-item :label="col.label" :prop="col.prop">
                        <Com v-model="model[col.prop]" :component="col.component" />
                    </el-form-item>
                </el-col>
            </el-row>
        </el-form>
        <template #footer>
            <div class="dialog-footer">
                <el-button type="primary" @click="submit">确定</el-button>
                <el-button type="warning" @click="reset">重置</el-button>
                <el-button @click='emit("close")'>取消</el-button>
            </div>
        </template>
    </y-dialog>
</template>
  