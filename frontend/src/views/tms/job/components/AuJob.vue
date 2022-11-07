<template>
    <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col :span="12">
                    <el-form-item label="任务名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入任务名称" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="任务分组" prop="group">
                        <el-select v-model="form.group" placeholder="请选择">
                            <el-option v-for="dict in sys_job_group" :key="dict.value" :label="dict.label"
                                :value="dict.value">
                            </el-option>
                        </el-select>
                    </el-form-item>
                </el-col>
            </el-row>

            <el-row>
                <el-col :span="12">
                    <el-form-item label="任务类型" prop="type">
                        <el-select v-model="form.type" placeholder="请选择任务类型" clearable>
                            <el-option v-for="dict in sys_job_type" :key="dict.value" :label="dict.label"
                                :value="dict.value" />
                        </el-select>
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="动态匹配" prop="isdt">
                        <el-select v-model="form.isdt" placeholder="是否动态匹配" clearable>
                            <el-option v-for="dict in sys_yes_no" :key="dict.value" :label="dict.label"
                                :value="dict.value" />
                        </el-select>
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
                        <el-input v-model="form.cases" type="textarea"
                            placeholder="请输入测试用例，如：AAA_BBB_CCC_001,AAA_BBB_DDD_001" />
                    </el-form-item>
                </el-col>
            </el-row>

            <el-row>
                <el-col :span="24">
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
                        <el-input v-model="form.env"
                            placeholder='请输入执行环境，如：{"host":"XXX","post":"XXX","username":"XXX","password":"XXX"}' />
                    </el-form-item>
                </el-col>
            </el-row>

            <el-row>
                <el-col :span="24">
                    <el-form-item prop="product">
                        <template #label>
                            <span>
                                产品参数
                                <el-tooltip placement="top">
                                    <template #content>
                                        <div>
                                            产品参数示例：{"ppath":"XXXX"}
                                            <br />参数说明：参数请采用JSON格式
                                        </div>
                                    </template>
                                    <el-icon>
                                        <question-filled />
                                    </el-icon>
                                </el-tooltip>
                            </span>
                        </template>
                        <el-input v-model="form.product" type="textarea" placeholder='请输入产品参数，如：{"ppath":"XXXX"}' />
                    </el-form-item>
                </el-col>
            </el-row>

            <el-row>
                <el-col :span="24">
                    <el-form-item prop="params">
                        <template #label>
                            <span>
                                比对参数
                                <el-tooltip placement="top">
                                    <template #content>
                                        <div>
                                            比对参数示例：{"ignore_string_case":False,"ignore_order":False}
                                            <br />参数说明：参数请采用JSON格式
                                        </div>
                                    </template>
                                    <el-icon>
                                        <question-filled />
                                    </el-icon>
                                </el-tooltip>
                            </span>
                        </template>
                        <el-input v-model="form.params" type="textarea"
                            placeholder='请输入执行参数，如：{"ignore_string_case":False,"ignore_order":False}' />
                    </el-form-item>
                </el-col>
            </el-row>

            <el-row>
                <el-col :span="24">
                    <el-form-item prop="target">
                        <template #label>
                            <span>
                                目标路径
                                <el-tooltip placement="top">
                                    <template #content>
                                        <div>
                                            目标路径示例：C:/school/logs/
                                            <br />参数说明：仅在离线模式下使用
                                        </div>
                                    </template>
                                    <el-icon>
                                        <question-filled />
                                    </el-icon>
                                </el-tooltip>
                            </span>
                        </template>
                        <el-input v-model="form.target" placeholder="请输入目标路径，如：C:/school/logs/" />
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
</template>
  
<script setup name="AddMod">
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";
import { listUser } from "@/api/system/user";

const { proxy } = getCurrentInstance();
const { sys_job_group, sys_job_status, sys_yes_no, sys_job_type } =
    proxy.useDict(
        "sys_job_group",
        "sys_job_status",
        "sys_yes_no",
        "sys_job_type"
    );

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
  