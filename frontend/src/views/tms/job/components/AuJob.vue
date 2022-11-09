<template>
    <div>
        <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px"
            append-to-body>
            <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
                <el-row>
                    <el-col :span="24">
                        <el-form-item label="任务名称" prop="name">
                            <el-input v-model="form.name" placeholder="请输入任务名称" />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="任务分组" prop="group">
                            <y-select v-model="form.group" placeholder="请选择任务分组" :options="sys_job_group" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="任务类型" prop="type">
                            <y-select v-model="form.type" placeholder="请选择任务分组" :options="sys_job_type" />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="12">
                        <el-form-item prop="env">
                            <template #label>
                                <span>
                                    被测设备
                                    <el-tooltip placement="top">
                                        <template #content>
                                            <div>
                                                执行环境示例：{"host":"XXX","post":"XXX","username":"XXX","password":"XXX"}
                                                <br />参数说明：参数请采用JSON格式
                                            </div>
                                        </template>
                                        <el-icon>
                                            <question-filled />
                                        </el-icon>
                                    </el-tooltip>
                                </span>
                            </template>
                            <y-select v-model="form.parent" placeholder="请选择执行环境" :getOptions="listDevice" type="api" />
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item prop="env">
                            <template #label>
                                <span>
                                    执行环境
                                    <el-tooltip placement="top">
                                        <template #content>
                                            <div>
                                                执行环境示例：{"host":"XXX","post":"XXX","username":"XXX","password":"XXX"}
                                                <br />参数说明：参数请采用JSON格式
                                            </div>
                                        </template>
                                        <el-icon>
                                            <question-filled />
                                        </el-icon>
                                    </el-tooltip>
                                </span>
                            </template>
                            <y-select v-model="form.parent" placeholder="请选择执行环境" :getOptions="listDevice" type="api" />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="24">
                        <el-form-item prop="cases">
                            <template #label>
                                <span>
                                    执行用例
                                    <el-tooltip placement="top">
                                        <template #content>
                                            <div>
                                                测试用例示例：AAA_BBB_CCC_001,AAA_BBB_DDD_001
                                                <br />参数说明：多个参数用英文“,”隔开
                                            </div>
                                        </template>
                                        <el-icon>
                                            <question-filled />
                                        </el-icon>
                                    </el-tooltip>
                                </span>
                            </template>
                            <!-- <el-input v-model="form.cases" type="textarea"
                                placeholder="请输入测试用例，如：AAA_BBB_CCC_001,AAA_BBB_DDD_001" /> -->
                            <y-tree-select :getOptions="listTestCase" multiple :render-after-expand="false"
                                show-checkbox />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="24">
                        <el-form-item prop="invokeTarget">
                            <template #label>
                                <span>
                                    执行脚本
                                    <el-tooltip placement="top">
                                        <template #content>
                                            <div>
                                                Bean调用示例：ryTask.ryParams('ry')
                                                <br />Class类调用示例：com.ruoyi.quartz.task.RyTask.ryParams('ry')
                                                <br />参数说明：支持字符串，布尔类型，长整型，浮点型，整型
                                            </div>
                                        </template>
                                        <el-icon>
                                            <question-filled />
                                        </el-icon>
                                    </el-tooltip>
                                </span>
                            </template>
                            <el-input v-model="form.invokeTarget" placeholder="请输入调用目标字符串" />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="24">
                        <el-form-item prop="params">
                            <template #label>
                                <span>
                                    执行参数
                                    <el-tooltip placement="top">
                                        <template #content>
                                            <div>
                                                执行参数示例：{"ppath":"XXXX"}
                                                <br />参数说明：参数请采用JSON格式
                                            </div>
                                        </template>
                                        <el-icon>
                                            <question-filled />
                                        </el-icon>
                                    </el-tooltip>
                                </span>
                            </template>
                            <el-input v-model="form.params" type="textarea" placeholder='请输入执行参数，如：{"path":"XXXX"}' />
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="24">
                        <el-form-item label="cron表达式" prop="cronExpression">
                            <el-input v-model="form.cronExpression" placeholder="请输入cron执行表达式">
                                <template #append>
                                    <el-button type="primary" @click="handleShowCron">
                                        生成表达式
                                        <i class="el-icon-time el-icon--right"></i>
                                    </el-button>
                                </template>
                            </el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="24">
                        <el-form-item label="执行策略" prop="misfirePolicy">
                            <el-radio-group v-model="form.misfirePolicy">
                                <el-radio-button label="1">立即执行</el-radio-button>
                                <el-radio-button label="2">执行一次</el-radio-button>
                                <el-radio-button label="3">放弃执行</el-radio-button>
                            </el-radio-group>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="是否并发" prop="concurrent">
                            <el-radio-group v-model="form.concurrent">
                                <el-radio-button label="0">允许</el-radio-button>
                                <el-radio-button label="1">禁止</el-radio-button>
                            </el-radio-group>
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
        <y-dialog title="Cron表达式生成器" v-model="openCron" append-to-body destroy-on-close>
            <crontab ref="crontabRef" @hide="openCron = false" @fill="crontabFill" :expression="expression"></crontab>
        </y-dialog>
    </div>
</template>
  
<script setup name="AddMod">
import { listDevice } from "@/api/oms/device";
import { listTestCase } from "@/api/tms/testcase"
import Crontab from '@/components/Crontab'
import YTreeSelect from '@/components/YTreeSelect'

const { proxy } = getCurrentInstance();
const { sys_job_group, sys_job_status, sys_yes_no, sys_job_type } =
    proxy.useDict(
        "sys_job_group",
        "sys_job_status",
        "sys_yes_no",
        "sys_job_type"
    );

const openCron = ref(false);
const expression = ref("");


const data = reactive({
    form: {},
    queryParams: {
        page: 1,
        limit: 10,
        name: undefined,
        group: undefined,
        status: undefined,
    },
    rules: {
        name: [{ required: true, message: "任务名称不能为空", trigger: "blur" }],
        group: [{ required: true, message: "任务类型不能为空", trigger: "blur" }],
        cases: [{ required: true, message: "执行用例不能为空", trigger: "blur" }],
        env: [{ required: true, message: "执行环境不能为空", trigger: "blur" }],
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
})

/** cron表达式按钮操作 */
function handleShowCron() {
    expression.value = form.value.cronExpression;
    openCron.value = true;
}

/** 确定后回传值 */
function crontabFill(value) {
    form.value.cronExpression = value;
}

/** 打开对话框事件 */
function beforeOpen() {
    switch (props.operType) {
        case "update":
            props.getMethod(props.id).then((res) => {
                form.value = res.data;
            });
        default:
            form.value = {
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
    proxy.$refs['addRef'].validate((valid) => {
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
  