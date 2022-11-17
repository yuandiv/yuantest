<template>
    <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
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
                    <el-form-item label="任务类型" prop="type">
                        <y-select v-model="form.type" placeholder="请选择任务类型" :options="sys_job_type"
                            @change="handleTypeChange" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="任务分组" prop="group">
                        <y-select v-model="form.group" placeholder="请选择任务分组" :options="sys_job_group" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="被测设备" prop="dut">
                        <y-select v-model="form.dut" placeholder="请选择被测设备" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(form.dut, form.dut_ip)
                                : []
                        " :getOptions="listDevice" descKey="ip" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="执行环境" prop="env">
                        <y-select v-model="form.env" placeholder="请选择执行环境" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(form.env, form.env_ip)
                                : []
                        " :getOptions="listDevice" descKey="ip" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="被测产品" prop="product">
                        <y-select v-model="form.product" placeholder="请选择所属产品" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(form.product, form.product_name)
                                : []
                        " :getOptions="listProduct" @change="changeProductOptions" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="负责人" prop="owner">
                        <y-select v-model="form.owner" placeholder="请选择负责人" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(form.owner, form.owner_name)
                                : []
                        " :getOptions="listUser" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="选择用例" prop="cases">
                        <y-tree-select v-model="form.cases" :getOptions="treeselect" :params="queryParams" multiple
                            :render-after-expand="false" show-checkbox />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row v-if="automate">
                <el-col :span="24">
                    <el-form-item prop="invokeScript">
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
                        <el-input v-model="form.invokeScript" placeholder="请输入调用目标脚本" />
                    </el-form-item>
                </el-col>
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
                <el-col :span="24">
                    <el-form-item label="Cron表达式" prop="cronExpression">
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
            </el-row>
            <el-form-item label="备注" prop="remark">
                <el-input v-model="form.remark" placeholder="请输入备注信息" type="textarea" />
            </el-form-item>
        </el-form>
        <y-dialog title="Cron表达式生成器" v-model="openCron" append-to-body destroy-on-close>
            <crontab @submit="submitCronTab" @close="openCron = false" :expression="expression">
            </crontab>
        </y-dialog>

        <template #footer>
            <div class="dialog-footer">
                <el-button type="primary" @click="submit">确定</el-button>
                <el-button type="warning" @click="reset">重置</el-button>
                <el-button @click='emit("close")'>取消</el-button>
            </div>
        </template>
    </y-dialog>
</template>
  
<script setup name="AuMod">
import { listProduct } from "@/api/pms/product"
import { listUser } from "@/api/system/user";
import { listDevice } from "@/api/oms/device";
import { treeselect } from "@/api/pms/module"
import Crontab from '@/components/Crontab'
import YTreeSelect from '@/components/YTreeSelect'

const { proxy } = getCurrentInstance();
const { sys_job_group, sys_job_type } =
    proxy.useDict(
        "sys_job_group",
        "sys_job_type"
    );

const emit = defineEmits(['submited', 'close'])

const automate = ref(false)
const openCron = ref(false);
const openSelectCases = ref(false);
const expression = ref("");

const data = reactive({
    form: {},
    queryParams: {
        page: 1,
        limit: 10,
        name: undefined,
        group: undefined,
        status: undefined,
        product: undefined,
        protocol: undefined,
        showcase: true
    },
    rules: {
        name: [{ required: true, message: "任务名称不能为空", trigger: "blur" }],
        type: [{ required: true, message: "任务类型不能为空", trigger: "blur" }],
        group: [{ required: true, message: "任务分组不能为空", trigger: "blur" }],
        dut: [{ required: true, message: "被测设备不能为空", trigger: "blur" }],
        env: [{ required: true, message: "执行环境不能为空", trigger: "blur" }],
        product: [{ required: true, message: "被测产品不能为空", trigger: "blur" }],
        cases: [{ required: true, message: "执行用例不能为空", trigger: "blur" }],
        owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
    },
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
    id: { type: Number, default: null },
    operType: { type: String, default: "add" },
    getMethod: { type: Function, default: undefined },
    addMethod: { type: Function, default: undefined },
    updateMethod: { type: Function, default: undefined },
})

/** 处理不同任务类型下界面联动 */
function handleTypeChange(val) {
    automate.value = (val === '1') ? true : false
}

/** 选择用例按钮操作 */
function handleSelectCases() {
    openSelectCases.value = true;
}

/** cron表达式按钮操作 */
function handleShowCron() {
    expression.value = form.value.cronExpression;
    openCron.value = true;
}

/** 确定后回传值 */
function submitCronTab(value) {
    form.value.cronExpression = value;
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
        type: "0",
        group: "0",
        status: "0",
    };
    proxy.resetForm("addRef");
    handleTypeChange()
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

/** 获取选中的产品对象信息 */
function changeProductOptions(val) {
    queryParams.value.product = val;
}
</script>
  