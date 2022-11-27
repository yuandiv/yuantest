<template>
    <y-dialog @open="open" @close="emit('close')" width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col :span="12">
                    <el-form-item label="需求关闭类型" prop="closedType">
                        <y-select v-model="form.closedType" placeholder="请选择需求分类" :options="pms_req_close" />
                    </el-form-item>
                </el-col>
            </el-row>

            <el-row>
                <el-col>
                    <el-form-item label="备注" prop="desc">
                        <el-input v-model="form.remark" placeholder="请输入备注信息" type="textarea" />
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

<script setup name="ClReq">

const { proxy } = getCurrentInstance();
const { pms_req_close} =
    proxy.useDict(
        "pms_req_close",
    );

const emit = defineEmits(["submited", "close"]);

const data = reactive({
    form: {},
    queryParams: {
        nopaginate: true,
        product: undefined,
        version: undefined,
        module: undefined,
        name: undefined,
    },
    rules: {
        product: [{ required: true, message: "产品名称不能为空", trigger: "blur" }],
        version: [{ required: true, message: "版本名称不能为空", trigger: "blur" }],
        module: [{ required: true, message: "模块名称不能为空", trigger: "blur" }],
        name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
        owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
        priority: [{ required: true, message: "优先级不能为空", trigger: "blur" }],
        desc: [{ required: true, message: "需求描述不能为空", trigger: "blur" }],
        criteria: [
            { required: true, message: "验收标准不能为空", trigger: "blur" },
        ],
    },
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
    id: { type: String, default: "" },
    operType: { type: String, default: "add" },
    getMethod: { type: Function, default: undefined },
    addMethod: { type: Function, default: undefined },
    updateMethod: { type: Function, default: undefined },
});

/** 获取选中的产品对象信息 */
function changeProductOptions(val) {
    queryParams.value.product = val;
    form.value.version = undefined;
    form.value.module = undefined;
    form.value.parent = undefined;
}

/** 获取选中的模块对象信息 */
function changeModuleOptions(val) {
    queryParams.value.module = val;
    form.value.parent = undefined;
}

/** 打开对话框事件 */
function open() {
    switch (props.operType) {
        case "update":
            props.getMethod(props.id).then((res) => {
                form.value = res.data;
                queryParams.value.product = form.value.product;
                queryParams.value.version = form.value.version;
                queryParams.value.module = form.value.model;
            });
        default:
            reset();
    }
}

/** 重置Form方法 */
function reset() {
    form.value = {
        status: "0",
        priority: "0",
    };
    proxy.resetForm("addRef");
}

/** 提交按钮事件 */
function submit() {
    proxy.$refs["addRef"].validate((valid) => {
        if (valid) {
            if (form.value.id != undefined) {
                props.updateMethod(form.value).then((res) => {
                    proxy.$modal.msgSuccess("修改成功");
                    submited()
                });
            } else {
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
