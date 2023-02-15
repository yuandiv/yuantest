<template>
    <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
        <el-form v-loading="loading" ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col>
                    <el-form-item label="用例名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入用例名称" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="用例编号" prop="name">
                        <el-input v-model="form.number" placeholder="请输入用例编号" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="用例类型" prop="type">
                        <y-select v-model="form.type" :options="sms_protocase_type" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="所属产品" prop="product">
                        <y-select v-model="form.product" placeholder="请选择所属产品" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(form.product, form.product_name)
                                : []
                        " :getOptions="listProduct" @change="changeProductOptions" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="所属模块" prop="module">
                        <y-select v-model="form.module" placeholder="请选择所属模块" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(form.module, form.module_name)
                                : []
                        " :getOptions="listModule" :params="queryParams" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row v-if="form.type === '0'" :gutter="10">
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
                    <el-form-item label="数据包" prop="pcap">
                        <el-input v-model="form.pcap" placeholder="请输入数据包路径" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">

                <el-col :span="12">
                    <el-form-item label="状态" prop="status">
                        <y-radio v-model="form.status" :options="sys_normal_disable" />
                    </el-form-item>
                </el-col>
            </el-row>

            <el-row>
                <el-col>
                    <el-form-item label="期望值" prop="expect">
                        <el-input v-model="form.expect" type="textarea" placeholder="请输入期望值" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="规则文件" prop="rule">
                        <el-input v-model="form.rule" placeholder="请输入规则文件路径" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="备注" prop="remark">
                        <md-editor v-model="form.remark" placeholder="请输入备注信息" />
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
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";
import { listType } from "@/api/sms/protocol/type";
import { listField } from "@/api/sms/protocol/field";

const { proxy } = getCurrentInstance();
const { sms_protocase_type, sys_normal_disable } = proxy.useDict("sms_protocase_type", "sys_normal_disable");

const emit = defineEmits(['submited', 'close'])

const loading = ref(false);

const data = reactive({
    form: {},
    queryParams: {
        product: undefined,
        module: undefined,
        protocol: undefined,
        field: undefined,
        name: undefined,
        status: undefined,
        page: 1,
        limit: 10,
    },
    rules: {
        name: [{ required: true, message: "用例名称不能为空", trigger: "blur" }],
        type: [{ required: true, message: "用例类型不能为空", trigger: "blur" }],
        product: [
            { required: true, message: "所属产品不能为空", trigger: "blur" },
        ],
        module: [
            { required: true, message: "所属模块不能为空", trigger: "blur" },
        ],
        protocol: [{ required: true, message: "协议类型不能为空", trigger: "blur" }],
        field: [{ required: true, message: "协议字段不能为空", trigger: "blur" }],
        pcap: [{ required: true, message: "数据包路径不能为空", trigger: "blur" }],
        exp: [{ required: true, message: "期望值不能为空", trigger: "blur" }],
        status: [
            { required: true, message: "用例状态不能为空", trigger: "blur" },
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
    form.value.module = undefined;
}

/** 打开对话框事件 */
function open() {
    switch (props.operType) {
        case "update":
            loading.value = true
            props.getMethod(props.id).then((res) => {
                form.value = res.data;
                queryParams.value.protocol = form.value.protocol;
                loading.value = false
            });
        default:
            reset()
    }
}

/** 重置Form方法 */
function reset() {
    form.value = {
        type: "0",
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
