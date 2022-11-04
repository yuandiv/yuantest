<template>
    <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col>
                    <el-form-item label="需求名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入需求名称" clearable />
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
                        " :getOptions="listProduct" type="api" @change="changeProductOptions" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="所属模块" prop="module">
                        <y-select v-model="form.module" placeholder="请选择所属模块" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(form.module, form.module_name)
                                : []
                        " :getOptions="listModule" type="api" @change="changeModuleOptions" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="负责人" prop="owner">
                        <y-select v-model="form.owner" placeholder="请选择所负责人" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(form.owner, form.owner_name)
                                : []
                        " :getOptions="listUser" type="api" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="优先级" prop="priority">
                        <y-select v-model="form.priority" placeholder="请选择优先级" :options="sys_priority_level" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="需求来源" prop="cfrom">
                        <y-select v-model="form.cfrom" placeholder="请选择需求来源" :options="pms_req_cfrom" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="需求分类" prop="type">
                        <y-select v-model="form.type" placeholder="请选择需求分类" :options="pms_req_type" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="父需求" prop="parent">
                        <y-select v-model="form.parent" placeholder="请选择父需求" :options="
                            props.operType === 'update'
                                ? proxy.initOptions(form.parent, form.parent_name)
                                : []
                        " :getOptions="listRequirement" type="api" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="状态" prop="status">
                        <y-radio v-model="form.status" :options="sys_normal_disable" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="需求描述" prop="desc">
                        <el-input v-model="form.desc" placeholder="请输入备注信息" type="textarea" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="验收标准" prop="criteria">
                        <el-input v-model="form.criteria" placeholder="请输入备注信息" type="textarea" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="备注" prop="remark">
                        <el-input v-model="form.remark" placeholder="请输入备注信息" type="textarea" />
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

<script setup name="AddReq">
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";
import { listRequirement } from "@/api/pms/requirement";
import { listUser } from "@/api/system/user";

const { proxy } = getCurrentInstance();
const { sys_priority_level, pms_req_cfrom, pms_req_type, sys_normal_disable } = proxy.useDict("sys_priority_level", "pms_req_cfrom", "pms_req_type", "sys_normal_disable");

const data = reactive({
    form: {},
    queryParams: {
        nopaginate: true,
        product: undefined,
        version: undefined,
        module: undefined,
        name: undefined,
    },
    rules: {
        product: [
            { required: true, message: "产品名称不能为空", trigger: "blur" },
        ],
        version: [
            { required: true, message: "版本名称不能为空", trigger: "blur" },
        ],
        module: [
            { required: true, message: "模块名称不能为空", trigger: "blur" },
        ],
        name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
        owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
        priority: [
            { required: true, message: "优先级不能为空", trigger: "blur" },
        ],
        desc: [{ required: true, message: "需求描述不能为空", trigger: "blur" }],
        criteria: [
            { required: true, message: "验收标准不能为空", trigger: "blur" },
        ],
    }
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

/** 获取选中的产品对象信息 */
function changeProductOptions(val) {
    queryParams.product = val;
    form.version = undefined;
    form.module = undefined;
    form.parent = undefined;
}

/** 获取选中的模块对象信息 */
function changeModuleOptions(val) {
    queryParams.module = val;
    form.parent = undefined;
}

/** 打开对话框事件 */
function beforeOpen() {
    switch (props.operType) {
        case "update":
            props.getMethod(props.id).then((res) => {
                form.value = res.data;
                queryParams.product = form.product;
                queryParams.version = form.version;
                queryParams.module = form.model;
            });
        default:
            form.value = {
                status: "0",
                priority: "0",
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