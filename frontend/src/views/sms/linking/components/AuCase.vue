<template>
    <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col :span="12">
                    <el-form-item label="所属产品" prop="product">
                        <y-select v-model="form.product" placeholder="请选择所属产品" :getOptions="listProduct"
                            @change="changeProductOptions" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="用例状态" prop="status">
                        <y-radio v-model="form.status" :options="sys_normal_disable" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="协议名称" prop="protocol">
                        <y-select v-model="form.protocol" placeholder="请选择协议名称" :getOptions="listProtocolType"
                            :params="queryParams" @change="changeProtocolTypeOptions" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="字段名称" prop="field">
                        <y-select v-model="form.field" placeholder="请选择字段名称" :getOptions="listProtocolField"
                            :params="queryParams" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="用例编号" prop="number">
                        <el-input v-model="form.number" placeholder="请输入用例编号" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="用例名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入用例名称" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="样本数据" prop="pcap">
                        <el-input v-model="form.pcap" placeholder="请输入样本数据" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="样本规则" prop="rule">
                        <el-input v-model="form.rule" placeholder="请输入样本规则" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="期望值" prop="expect">
                        <el-input v-model="form.expect" placeholder="请输入期望值" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="备注" prop="remark">
                        <editor v-model="form.remark" placeholder="请输入备注信息" />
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
import { listProtocolType } from "@/api/sms/protocol/type";
import { listProtocolField } from "@/api/sms/protocol/field";

const { proxy } = getCurrentInstance();
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");

const emit = defineEmits(['submited', 'close'])

const data = reactive({
    form: {},
    queryParams: {
        product: undefined,
    },
    rules: {
        product: [{ required: true, message: "所属产品不能为空", trigger: "blur" }],
        protocol: [{ required: true, message: "协议名称不能为空", trigger: "blur" }],
        field: [{ required: true, message: "字段名称不能为空", trigger: "blur" }],
        number: [{ required: true, message: "用例编号不能为空", trigger: "blur" }],
        name: [{ required: true, message: "接口名称不能为空", trigger: "blur" }],
        status: [{ required: true, message: "接口状态不能为空", trigger: "blur" }],
    }
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
    id: { type: String, default: "" },
    operType: { type: String, default: "add" },
    getMethod: { type: Function, default: undefined },
    addMethod: { type: Function, default: undefined },
    updateMethod: { type: Function, default: undefined },
})

/** 获取选中的产品对象信息 */
function changeProductOptions(val) {
    queryParams.value.product = val;
    form.value.protocol = undefined;
    form.value.field = undefined;
}

/** 获取选中的产品对象信息 */
function changeProtocolTypeOptions(val) {
    queryParams.value.protocol = val;
    form.value.field = undefined;
}

/** 打开对话框事件 */
function open() {
    switch (props.operType) {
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
    proxy.$refs['addRef'].validate((valid) => {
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