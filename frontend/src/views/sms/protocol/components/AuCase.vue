<template>
    <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-position="top" label-width="120px">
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
                            <el-tab-pane label="详情" name="base">
                                <el-row >
                                    <el-col>
                                        <el-form-item label="用例名称" prop="name">
                                            <el-input v-model="form.name" placeholder="请输入用例名称" />
                                        </el-form-item>
                                    </el-col>                                   
                                </el-row>
                                <el-row :gutter="10">
                                    <el-col :span="12">
                                        <el-form-item label="用例类型" prop="type">
                                            <y-select v-model="form.type" :options="sms_protocase_type" />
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
                                <el-row v-if="form.type === 'Y'" :gutter="10">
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
                                        <el-form-item label="期望值" prop="exp">
                                            <el-input v-model="form.exp" type="textarea" placeholder="请输入期望值" />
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
                                            <el-input v-model="form.remark" type="textarea"
                                                placeholder="请输入内容"></el-input>
                                        </el-form-item>
                                    </el-col>
                                </el-row>
                            </el-tab-pane>
                            <el-tab-pane label="参数" name="reqParams">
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
                            <el-tab-pane label="前置" name="reqPre">研发中</el-tab-pane>
                            <el-tab-pane label="后置" name="reqReal">研发中</el-tab-pane>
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
                <el-button type="primary" @click="submit">确定</el-button>
                <el-button type="warning" @click="reset">重置</el-button>
                <el-button @click='emit("close")'>取消</el-button>
            </div>
        </template>
    </y-dialog>
</template>

<script setup name="AuCase">
import { Splitpanes, Pane } from "splitpanes";
import "splitpanes/dist/splitpanes.css";
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";
import { listType } from "@/api/sms/protocol/type";
import { listField } from "@/api/sms/protocol/field";

const { proxy } = getCurrentInstance();
const { sms_protocase_type, sys_normal_disable } = proxy.useDict("sms_protocase_type", "sys_normal_disable");

const emit = defineEmits(['submited', 'close'])

const response = ref(false);
const reqTabsActive = ref('base');
const resTabsActive = ref('packet');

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

/** 步骤详细对话框事件 */
function handleSend() {
    console.log('发送数据包')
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
