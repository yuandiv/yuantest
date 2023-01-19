<template>
    <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col>
                    <el-form-item label="用例编号" prop="number">
                        <el-input v-model="form.number" placeholder="请输入用例编号" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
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
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";

const { proxy } = getCurrentInstance();
const { sys_yes_no, sys_normal_disable } = proxy.useDict("sys_yes_no", "sys_normal_disable");

const emit = defineEmits(['submited', 'close'])

const data = reactive({
    form: {},
    queryParams: {
        product: undefined,
        module: undefined,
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
        product: [
            { required: true, message: "所属产品不能为空", trigger: "blur" },
        ],
        module: [
            { required: true, message: "所属模块不能为空", trigger: "blur" },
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
