<template>
    <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-position="top" label-width="120px">
            <el-row>
                <el-col>
                    <el-form-item label="" prop="product">
                        <el-input class="input-with-select">
                            <template #prepend>
                                <y-select v-model="form.type" placeholder="GET" :options="tms_bug_type"
                                    style="width: 115px" />
                            </template>
                            <template #append>
                                <el-button @click="submitFileForm">发送</el-button>
                            </template>
                        </el-input>
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="20">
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
            <el-row :gutter="20">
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
                    <el-form-item label="接口描述" prop="desc">
                        <el-input v-model="form.desc" type="textarea" placeholder="请输入内容"></el-input>
                    </el-form-item>
                </el-col>
            </el-row>
            <el-collapse v-model="activeNames" @change="handleChange">
                <el-collapse-item title="请求信息" name="1">
                    <el-card>
                        <el-tabs v-model="activeName" class="demo-tabs" @tab-click="handleClick">
                            <el-tab-pane label="Params" name="reqParams">Config</el-tab-pane>
                            <el-tab-pane label="请求头" name="reqHeader">User</el-tab-pane>
                            <el-tab-pane label="请求体" name="reqBody">Role</el-tab-pane>
                            <el-tab-pane label="认证" name="reqAuth">认证配置</el-tab-pane>
                            <el-tab-pane label="设置" name="setting">其他设置</el-tab-pane>
                            <el-tab-pane label="前置操作" name="reqPre">前置操作</el-tab-pane>
                            <el-tab-pane label="后置操作" name="reqReal">后置操作</el-tab-pane>
                            <el-tab-pane label="断言操作" name="reqAssert">断言操作</el-tab-pane>
                        </el-tabs>
                    </el-card>
                </el-collapse-item>
                <el-collapse-item title="响应信息" name="2">
                    <el-card>
                        <el-tabs v-model="activeName" class="demo-tabs" @tab-click="handleClick">
                            <el-tab-pane label="响应体" name="resBody">响应体</el-tab-pane>
                            <el-tab-pane label="响应头" name="resHeader">响应头</el-tab-pane>
                            <el-tab-pane label="控制台" name="console">控制台</el-tab-pane>
                            <el-tab-pane label="断言" name="resAssert">断言</el-tab-pane>
                            <el-tab-pane label="提取" name="resCollect">提取</el-tab-pane>
                            <el-tab-pane label="请求内容" name="content">请求内容</el-tab-pane>
                        </el-tabs>
                    </el-card>
                </el-collapse-item>
            </el-collapse>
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
  
<script setup name="AuProto">
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";

const { proxy } = getCurrentInstance();
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");

const emit = defineEmits(['submited', 'close'])

const data = reactive({
    form: {},
    queryParams: {
        product: undefined,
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
    font-weight:700;
}
</style>