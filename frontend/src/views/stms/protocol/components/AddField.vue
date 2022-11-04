<template>
    <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col :span="12">
                    <el-form-item label="字段名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入字段名称" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="协议名称">
                        <y-select v-model="form.protocol" placeholder="请选择协议名称" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(
                                    this.form.protocol,
                                    this.form.protocol_name
                                )
                                : []
                        " :getOptions="listProtocolType" type="api" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="SDX别名" prop="sdx">
                        <el-input v-model="form.sdx" placeholder="请输入sdx别名" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="字段类型" prop="type">
                        <el-input v-model="form.type" placeholder="请输入字段类型" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="字段长度" prop="length">
                        <el-input v-model="form.length" placeholder="请输入字段长度" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="过滤条件" prop="tshark">
                        <el-input v-model="form.tshark" placeholder="请输入过滤条件" />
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
                <el-col :span="12">
                    <el-form-item label="是否解析" prop="isjx">
                        <y-radio v-model="form.isjx" :options="sys_yes_no" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="是否通联" prop="istl">
                        <y-radio v-model="form.istl" :options="sys_yes_no" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="是否筛选" prop="issx">
                        <y-radio v-model="form.issx" :options="sys_yes_no" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="字段状态" prop="status">
                        <y-radio v-model="form.status" :options="sys_normal_disable" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="字段示例" prop="demo">
                        <el-input v-model="form.demo" type="textarea" placeholder="请输入字段示例"></el-input>
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="备注" prop="remark">
                        <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"></el-input>
                    </el-form-item>
                </el-col>
            </el-row>
        </el-form>
        <template #footer>
            <div class="dialog-footer">
                <el-button type="primary" @click="submit">确 定</el-button>
                <el-button @click="cancel">取 消</el-button>
            </div>
        </template>
    </y-dialog>
</template>

<script setup name="AddField">
import { listType as listProtocolType } from "@/api/stms/protocol/type";

const { proxy } = getCurrentInstance();
const { sys_yes_no, sys_normal_disable } = proxy.useDict("sys_yes_no", "sys_normal_disable");

const data = reactive({
    form: {},
    queryParams: {
        protocol: undefined,
        name: undefined,
        sdx: undefined,
        desc: undefined,
        status: undefined,
        page: 1,
        limit: 10,
    },
    rules: {
        name: [{ required: true, message: "字段名称不能为空", trigger: "blur" }],
        isjx: [
            { required: true, message: "字段是否解析不能为空", trigger: "blur" },
        ],
        istl: [
            { required: true, message: "字段是否通联不能为空", trigger: "blur" },
        ],
        issx: [
            { required: true, message: "字段是否筛选不能为空", trigger: "blur" },
        ],
    },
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
});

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
                isjx: "Y",
                istl: "N",
                issx: "N",
                sort: 0,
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
    proxy.$refs["addRef"].validate((valid) => {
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
