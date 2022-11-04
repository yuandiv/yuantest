<template>
    <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col :span="12">
                    <el-form-item label="协议名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入协议名称" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="所属模块" prop="module">
                        <y-select v-model="form.module" placeholder="请选择所属模块" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(form.module, form.module_name)
                                : []
                        " :getOptions="listModule" type="api" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-form-item label="协议描述" prop="desc">
                <el-input v-model="form.desc" placeholder="请输入协议描述" />
            </el-form-item>
            <el-form-item label="状态" prop="status">
                <y-radio v-model="form.status" :options="sys_normal_disable" />
            </el-form-item>
            <el-form-item label="备注" prop="remark">
                <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"></el-input>
            </el-form-item>
        </el-form>
        <template #footer>
            <div class="dialog-footer">
                <el-button type="primary" @click="submit">确 定</el-button>
                <el-button @click="cancel">取 消</el-button>
            </div>
        </template>
    </y-dialog>
</template>
  
<script setup name="AddProto">
import { listModule } from "@/api/pms/module";

const { proxy } = getCurrentInstance();
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");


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
        name: [{ required: true, message: "协议名称不能为空", trigger: "blur" }],
        desc: [{ required: true, message: "协议类型不能为空", trigger: "blur" }],
    }
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
    id: { type: Number, default: null },
    open: { type: Boolean, default: false },
    title: { type: String, default: "" },
    operType: { type: String, default: "add" },
    getMethod: { type: Function, default: undefined },
    addMethod: { type: Function, default: undefined },
    updateMethod: { type: Function, default: undefined },
})

/** 打开对话框事件 */
function beforeOpen() {
    switch (props.operType) {
        case "update":
            props.getMethod(props.id).then((res) => {
                form.value = res.data;
                queryParams.product = form.product;
                queryParams.version = form.version;
                queryParams.module = form.model;
            });
        default:
            form.value = {
                status: "0",
            };
            proxy.resetForm("addRef");
    }
}

function afterSumbit() {
    proxy.$emit("afterSumbit");
}

function beforeClose() {
    proxy.$emit("beforeClose");
}

/** 提交按钮事件 */
function submit() {
    proxy.$refs['addRef'].validate((valid) => {
        if (valid) {
            if (form.value.id != undefined) {
                props.updateMethod(form.value).then((res) => {
                    proxy.$modal.msgSuccess("修改成功");
                    afterSumbit();
                });
            } else {
                props.addMethod(form.value).then((res) => {
                    proxy.$modal.msgSuccess("新增成功");
                    afterSumbit();
                });
            }
        }
    });
}

/** 关闭按钮事件 */
function cancel() {
    beforeClose();
}
</script>