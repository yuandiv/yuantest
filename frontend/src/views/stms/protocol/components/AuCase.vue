<template>
    <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col :span="12">
                    <el-form-item label="用例编号" prop="number">
                        <el-input v-model="form.number" placeholder="请输入用例编号" />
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
                    <el-form-item label="协议名称" prop="protocol">
                        <y-select v-model="form.protocol" placeholder="请选择协议名称" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(
                                    form.protocol,
                                    form.protocol_name
                                )
                                : []
                        " :getOptions="listType" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="字段名称" prop="field">
                        <y-select v-model="form.field" placeholder="请选择字段名称" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(
                                    form.field,
                                    form.field_name
                                )
                                : []
                        " :getOptions="listField" />
                    </el-form-item>
                </el-col>

            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="目标Pcap" prop="pcap">
                        <el-input v-model="form.pcap" placeholder="请输入sdx别名" />
                    </el-form-item>
                </el-col>
            </el-row>

            <el-row>
                <el-col>
                    <el-form-item label="目标Rule" prop="rule">
                        <el-input v-model="form.rule" placeholder="请输入目标Rule路径" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="期望值" prop="exp">
                        <el-input v-model="form.exp" placeholder="请输入期望值" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="备注" prop="remark">
                        <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"></el-input>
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

<script setup name="AuCase">
import { listType } from "@/api/stms/protocol/type";
import { listField } from "@/api/stms/protocol/field";

const { proxy } = getCurrentInstance();
const { sys_yes_no, sys_normal_disable } = proxy.useDict("sys_yes_no", "sys_normal_disable");

const emit = defineEmits(['submited', 'close'])

const data = reactive({
    form: {},
    queryParams: {
        protocol: undefined,
        field: undefined,
        number: undefined,
        status: undefined,
        page: 1,
        limit: 10,
    },
    rules: {
        number: [{ required: true, message: "用例编号不能为空", trigger: "blur" }],
        status: [
            { required: true, message: "用例状态不能为空", trigger: "blur" },
        ],
        protocol: [
            { required: true, message: "协议类型不能为空", trigger: "blur" },
        ],
        field: [
            { required: true, message: "协议字段不能为空", trigger: "blur" },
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

/** 打开对话框事件 */
function open() {
    switch (props.operType) {
        case "update":
            props.getMethod(props.id).then((res) => {
                form.value = res.data;
                queryParams.value.protocol = form.value.protocol;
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
