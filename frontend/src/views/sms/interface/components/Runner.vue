<template>
    <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
        <el-form ref="runnerRef" :model="form" :rules="rules" size="default" label-position="top" label-width="120px">
            <el-row :gutter="10">
                <el-col :span="4">
                    <el-form-item prop="method">
                        <y-select v-model="form.method" placeholder="GET" :options="sys_req_method"
                            style="width: 100%" />
                    </el-form-item>
                </el-col>
                <el-col :span="18">
                    <el-form-item prop="url">
                        <el-input v-model="form.url" placeholder="请输入请求地址" />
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
                <el-button type="primary" @click="submit">保存</el-button>
                <el-button type="warning" @click="reset">重置</el-button>
                <el-button @click='emit("close")'>取消</el-button>
            </div>
        </template>
    </y-dialog>
</template>
  
<script setup name="AuInterface">
import { Splitpanes, Pane } from "splitpanes";
import "splitpanes/dist/splitpanes.css";

const { proxy } = getCurrentInstance();
const { sys_req_method } = proxy.useDict("sys_req_method");

const emit = defineEmits(['close'])

const response = ref(false);
const reqTabsActive = ref('base');
const resTabsActive = ref('resBody');

const data = reactive({
    form: {},
    rules: {
    }
});

const { form, rules } = toRefs(data);

/** 打开对话框事件 */
function open() {

}


/** 重置Form方法 */
function reset() {
    proxy.resetForm("runnerRef");
}


/** 提交按钮事件 */
function submit() {
    proxy.$refs['runnerRef'].validate((valid) => {
        if (valid) {
            if (form.value.id != undefined) {
                props.updateMethod(form.value).then((res) => {
                    proxy.$modal.msgSuccess("修改成功");
                });
            } else {
                props.addMethod(form.value).then((res) => {
                    proxy.$modal.msgSuccess("新增成功");
                });
            }
        }
    });
}

/** 发送按钮事件 */
function handleSend() {
    console.log('发送数据包')
}

</script>

<style scoped>
/deep/ .el-collapse-item__header {
    font-size: 14px;
    font-weight: 700;
}
</style>