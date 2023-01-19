<template>
    <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-position="top" label-width="120px">
            <el-row :gutter="10">
                <el-col :span="4">
                    <el-form-item>
                        <y-select v-model="form.type" placeholder="GET" :options="tms_bug_type" style="width: 100%" />
                    </el-form-item>
                </el-col>
                <el-col :span="18">
                    <el-form-item prop="product">
                        <el-input></el-input>
                    </el-form-item>
                </el-col>
                <el-col :span="2">
                    <el-button @click="handleSend" type="primary" style="width: 100%;">发送</el-button>
                </el-col>
            </el-row>
            <splitpanes class="default-theme" horizontal>
                <pane>
                    <el-card>
                        <el-tabs v-model="reqTabsActive">
                            <el-tab-pane label="详情" name="base">
                                <el-row :gutter="10">
                                    <el-col :span="12">
                                        <el-form-item label="接口名称" prop="name">
                                            <el-input v-model="form.name" placeholder="请输入接口名称" />
                                        </el-form-item>
                                    </el-col>
                                    <el-col :span="12">
                                        <el-form-item label="状态" prop="status">
                                            <y-radio v-model="form.status" :options="sys_normal_disable" />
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
                                <el-row>
                                    <el-col>
                                        <el-form-item label="备注" prop="remark">
                                            <el-input v-model="form.remark" type="textarea"
                                                placeholder="请输入内容"></el-input>
                                        </el-form-item>
                                    </el-col>
                                </el-row>
                            </el-tab-pane>
                            <el-tab-pane label="参数" name="reqParams">Params</el-tab-pane>
                            <el-tab-pane label="请求头" name="reqHeader">请求头</el-tab-pane>
                            <el-tab-pane label="请求体" name="reqBody">请求体</el-tab-pane>
                            <el-tab-pane label="Cookie" name="reqCookie">Cookie</el-tab-pane>
                            <el-tab-pane label="认证" name="reqAuth">认证配置</el-tab-pane>
                            <el-tab-pane label="前置" name="reqPre">前置操作</el-tab-pane>
                            <el-tab-pane label="后置" name="reqReal">后置操作</el-tab-pane>
                            <el-tab-pane label="预期" name="reqExp">预期</el-tab-pane>
                            <el-tab-pane label="设置" name="setting">其他设置</el-tab-pane>
                        </el-tabs>
                    </el-card>
                </pane>
                <pane v-if="response">
                    <el-card>
                        <el-tabs v-model="resTabsActive">
                            <el-tab-pane label="响应体" name="resBody">响应体</el-tab-pane>
                            <el-tab-pane label="Cookie" name="resCookie">Cookie</el-tab-pane>
                            <el-tab-pane label="响应头" name="resHeader">响应头</el-tab-pane>
                            <el-tab-pane label="控制台" name="console">控制台</el-tab-pane>
                            <el-tab-pane label="原始内容" name="content">原始内容</el-tab-pane>
                            <el-tab-pane label="执行结果" name="result">执行结果</el-tab-pane>
                        </el-tabs>
                    </el-card>
                </pane>
            </splitpanes>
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
  
<script setup name="AuInterface">
import { Splitpanes, Pane } from "splitpanes";
import "splitpanes/dist/splitpanes.css";
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";

const { proxy } = getCurrentInstance();
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");

const emit = defineEmits(['submited', 'close'])

const response = ref(false);
const reqTabsActive = ref('base');
const resTabsActive = ref('resBody');

const data = reactive({
    form: {},
    queryParams: {
        product: undefined,
        module: undefined,
        name: undefined,
    },
    rules: {
        name: [{ required: true, message: "接口名称不能为空", trigger: "blur" }],
        product: [{ required: true, message: "所属产品不能为空", trigger: "blur" }],
        module: [{ required: true, message: "所属模块不能为空", trigger: "blur" }],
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
    form.value.module = undefined;
}

/** 打开对话框事件 */
function open() {
    switch (props.operType) {
        case "update":
            props.getMethod(props.id).then((res) => {
                form.value = res.data;
                queryParams.value.product = form.value.product;
                queryParams.value.module = form.value.model;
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

<style scoped>
/deep/ .el-collapse-item__header {
    font-size: 14px;
    font-weight: 700;
}
</style>