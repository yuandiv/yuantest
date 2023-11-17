<template>
    <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col :span="12">
                    <el-form-item label="字段名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入字段名称" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="字段状态" prop="status">
                        <y-radio v-model="form.status" :options="sys_normal_disable" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="字段类型" prop="type">
                        <y-select v-model="form.type" placeholder="请选择字段类型" :options="rms_field_type" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="字段长度" prop="length">
                        <el-input-number v-model="form.length" placeholder="请输入字段长度" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="字段描述" prop="desc">
                        <el-input v-model="form.desc" placeholder="请输入字段描述" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="备注" prop="remark">
                        <el-input v-model="form.remark" type="textarea" placeholder="请输入备注信息" />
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

<script setup name="AuField">

const route = useRoute();
const { proxy } = getCurrentInstance();
const { sys_normal_disable, rms_field_type } = proxy.useDict("sys_normal_disable", "rms_field_type");


const emit = defineEmits(['submited', 'close'])

const data = reactive({
    form: {},
    queryParams: {
        product: route.query.product,
        packet: route.params.packet,
        page: 1,
        limit: 10,
    },
    rules: {
        name: [{ required: true, message: "字段名称不能为空", trigger: "blur" }],
        status: [{ required: true, message: "字段状态不能为空", trigger: "blur" }],
    },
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
            reset()
    }
}

/** 重置Form方法 */
function reset() {
    form.value = {
        status: "0",
    };
    proxy.resetForm("addRef");
}


/** 提交按钮事件 */
function submit() {
    proxy.$refs["addRef"].validate((valid) => {
        if (valid) {
            form.value.product = queryParams.value.product
            form.value.packet = queryParams.value.packet
            if (form.value.id != undefined) {
                props.updateMethod(form.value).then((res) => {
                    proxy.$modal.msgSuccess("修改成功");
                    submited()
                });
            } else {
                form.value.parent = route.params.id
                props.addMethod(form.value).then((res) => {
                    proxy.$modal.msgSuccess("新增成功");
                    submited()
                });
            }
        }
    });
}

/** submited事件 */
function submited() {
    emit('submited')
    emit('close')
}
</script>
