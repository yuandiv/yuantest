<template>
    <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
        <el-form ref="runnerRef" :model="form" :rules="rules" size="default" label-position="top" label-width="120px">
            <el-row :gutter="10">
                <el-col :span="22">
                    <el-form-item prop="pcap">
                        <el-input v-model="form.pcap" placeholder="请输入Pcap路径" />
                    </el-form-item>
                </el-col>
                <el-col :span="2">
                    <el-button @click="handleSend" type="primary" style="width: 100%;">发送</el-button>
                </el-col>
            </el-row>
            <splitpanes class="default-theme" horizontal>
                <pane>
                    <el-card>
                        <el-tabs v-model="reqTabsActive" class="demo-tabs">
                            <el-tab-pane label="参数" name="params">
                                <!-- <el-table :data="form.params" border style="width: 100%"
                                    @row-dblclick="handleUpdateStep">
                                    <el-table-column prop="id" label="编号" width="60" />
                                    <el-table-column label="键" align="center" prop="key"
                                        :show-overflow-tooltip="true" />
                                    <el-table-column label="值" align="center" prop="value"
                                        :show-overflow-tooltip="true" />
                                    <el-table-column label="描述" align="center" prop="desc"
                                        :show-overflow-tooltip="true" />
                                </el-table> -->
                            </el-tab-pane>
                            <el-tab-pane label="前置" name="pre">研发中</el-tab-pane>
                            <el-tab-pane label="后置" name="real">研发中</el-tab-pane>
                            <el-tab-pane label="设置" name="setting">研发中</el-tab-pane>
                        </el-tabs>
                    </el-card>
                </pane>
                <pane v-if="response">
                    <el-card>
                        <el-tabs v-model="resTabsActive" class="demo-tabs">
                            <el-tab-pane label="Packet" name="packet">分组</el-tab-pane>
                            <el-tab-pane label="数据" name="resCookie">数据</el-tab-pane>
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

<script setup name="Runner">
import { Splitpanes, Pane } from "splitpanes";
import "splitpanes/dist/splitpanes.css";

const { proxy } = getCurrentInstance();

const emit = defineEmits(['close'])

const response = ref(false);
const reqTabsActive = ref('params');
const resTabsActive = ref('packet');

const data = reactive({
    form: {},
    rules: {
        name: [{ required: true, message: "用例名称不能为空", trigger: "blur" }],
    },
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
    proxy.$refs["runnerRef"].validate((valid) => {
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
