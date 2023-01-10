<template>
    <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col :span="12">
                    <el-form-item label="设备名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入设备名称" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="设备状态" prop="status">
                        <y-select v-model="form.status" placeholder="请选择设备状态" :options="sys_normal_disable" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="设备IP" prop="ip">
                        <el-input v-model="form.ip" placeholder="请输入设备IP" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="操作系统" prop="os">
                        <y-select v-model="form.os" placeholder="请选择操作系统" :options="sys_oper_system" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="设备型号" prop="number">
                        <el-input v-model="form.number" placeholder="请输入设备型号" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="登录类型" prop="loginType">
                        <y-select v-model="form.loginType" placeholder="请选择登录类型" :options="sys_login_type" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="用户名" prop="username">
                        <el-input v-model="form.username" placeholder="请输入设备用户名" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="密码" prop="password">
                        <el-input v-model="form.password" placeholder="请输入设备密码" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="备注" prop="remark">
                        <!-- <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"></el-input> -->
                        <BasicEditor v-model="form.remark" />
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
  
<script setup name="AuDevice">
import BasicEditor from "@/components/BasicEditor";
const { proxy } = getCurrentInstance();
const { sys_normal_disable, sys_oper_system, sys_login_type } = proxy.useDict("sys_normal_disable", "sys_oper_system", "sys_login_type");

const emit = defineEmits(['submited', 'close'])

const data = reactive({
    form: {},
    rules: {
        name: [{ required: true, message: "设备名称不能为空", trigger: "blur" }],
        status: [
            { required: true, message: "设备状态不能为空", trigger: "blur" },
        ],
        ip: [
            {
                required: true,
                pattern:
                    /^((2(5[0-5]|[0-4]\d))|[0-1]?\d{1,2})(\.((2(5[0-5]|[0-4]\d))|[0-1]?\d{1,2})){3}$/,
                message: "请输入正确的IP地址",
                trigger: "blur",
            },
        ],
        os: [{ required: true, message: "操作系统不能为空", trigger: "blur" }],
    }
});

const { form, rules } = toRefs(data);

const props = defineProps({
    id: { type: Number, default: null },
    operType: { type: String, default: "add" },
    getMethod: { type: Function, default: undefined },
    addMethod: { type: Function, default: undefined },
    updateMethod: { type: Function, default: undefined },
})

/** 打开对话框事件 */
function open() {
    switch (props.operType) {
        case "update":
            props.getMethod(props.id).then((res) => {
                form.value = res.data;
            });
        default:
            reset();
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
    proxy.$refs['addRef'].validate((valid) => {
        if (valid) {
            if (form.value.id != undefined) {
                props.updateMethod(form.value).then((res) => {
                    proxy.$modal.msgSuccess("修改成功");
                    submited();
                });
            } else {
                props.addMethod(form.value).then((res) => {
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

</script>