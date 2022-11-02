<template>
    <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" :label-position="labelPosition" size="default"
            label-width="120px">
            <el-row>
                <el-col :span="24">
                    <el-form-item label="缺陷名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入缺陷名称" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="所属产品" prop="product">
                        <y-select v-model="form.product" placeholder="请选择所属产品" :options="
                            this.operType === 'update'
                                ? this.initOptions(this.form.product, this.form.product_name)
                                : []
                        " :getOptions="listProduct" type="api" @change="changeProductOptions" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="所属模块" prop="module">
                        <y-select v-model="form.module" placeholder="请选择所属模块" :options="
                            this.operType === 'update'
                                ? this.initOptions(this.form.module, this.form.module_name)
                                : []
                        " :getOptions="listModule" type="api" @change="changeModuleOptions" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="影响版本" prop="impactVer">
                        <y-select v-model="form.impactVer" placeholder="请选择影响版本" :options="
                            this.operType === 'update'
                                ? this.initOptions(this.form.impactVer, this.form.impactVer_name)
                                : []
                        " :getOptions="listVersion" type="api" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="关联用例" prop="tcs">
                        <y-select v-model="form.tcs" placeholder="请选择所属模块" :options="
                            this.operType === 'update'
                                ? this.initOptions(this.form.tcs, this.form.tcs_name)
                                : []
                        " :getOptions="listTestCase" type="api" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="缺陷类型" prop="type">
                        <y-select v-model="form.type" placeholder="请选择缺陷类型" :options="this.dicts['tms_bug_type']" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="严重性" prop="gravity">
                        <y-select v-model="form.gravity" placeholder="请选择严重性"
                            :options="this.dicts['sys_gravity_level']" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="优先级" prop="priority">
                        <y-select v-model="form.priority" placeholder="请选择优先级"
                            :options="this.dicts['sys_priority_level']" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="期望解决时间" prop="expClosedTime">
                        <el-date-picker v-model="form.expClosedTime" type="datetime" placeholder="请选择期望解决时间"
                            style="width: 100%" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="负责人" prop="owner">
                        <y-select v-model="form.owner" placeholder="请选择所负责人" :options="
                            this.operType === 'update'
                                ? this.initOptions(this.form.owner, this.form.owner_name)
                                : []
                        " :getOptions="listUser" type="api" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="是否线上问题" prop="isOnline">
                        <y-radio v-model="form.isOnline" :options="this.dicts['sys_yes_no']" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="缺陷描述" prop="desc">
                        <el-input v-model="form.desc" placeholder="请输入缺陷描述" type="textarea" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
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

<script>
import { listProduct } from "@/api/pms/product";
import { listVersion } from "@/api/pms/version";
import { listModule } from "@/api/pms/module";
import { listTestCase } from "@/api/tms/testcase";
import { listUser } from "@/api/system/user";

export default {
    name: "AddBug",
    components: {},
    data() {
        const rules = {
            name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
            product: [
                { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            version: [
                { required: true, message: "版本名称不能为空", trigger: "blur" },
            ],
            module: [
                { required: true, message: "模块名称不能为空", trigger: "blur" },
            ],
            impactVer: [
                { required: true, message: "影响版本名称不能为空", trigger: "blur" },
            ],
            type: [{ required: true, message: "缺陷类型不能为空", trigger: "blur" }],
            gravity: [{ required: true, message: "严重性不能为空", trigger: "blur" }],
            priority: [
                { required: true, message: "优先级不能为空", trigger: "blur" },
            ],
            expClosedTime: [
                { required: true, message: "期望解决时间不能为空", trigger: "blur" },
            ],
            owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
            tcs: [{ required: true, message: "关联用例不能为空", trigger: "blur" }],
            isOnline: [
                { required: true, message: "是否线上缺陷不能为空", trigger: "blur" },
            ],
            desc: [{ required: true, message: "缺陷描述不能为空", trigger: "blur" }],
        };
        const queryParams = ref({
            nopaginate: true,
            product: undefined,
            version: undefined,
            module: undefined,
            name: undefined,
        });
        return {
            form: {},
            rules: rules,
            labelPosition: "top",
            queryParams: queryParams,
            listUser: listUser,
            listModule: listModule,
            listVersion: listVersion,
            listProduct: listProduct,
            listTestCase: listTestCase
        };
    },
    props: {
        id: { type: Number, default: null },
        open: { type: Boolean, default: false },
        title: { type: String, default: "" },
        dicts: { type: Object, default: undefined },
        operType: { type: String, default: "add" },
        getMethod: { type: Function, default: undefined },
        addMethod: { type: Function, default: undefined },
        updateMethod: { type: Function, default: undefined },
    },
    methods: {
        /** 获取选中的产品对象信息 */
        changeProductOptions(val) {
            this.queryParams.product = val;
            this.form.version = undefined;
            this.form.module = undefined;
            this.form.parent = undefined;
        },

        /** 获取选中的模块对象信息 */
        changeModuleOptions(val) {
            this.queryParams.module = val;
            this.form.parent = undefined;
        },

        /** 获取选中的模块对象信息 */
        changeModTypeOptions(val) { },

        /** 打开对话框事件 */
        beforeOpen() {
            switch (this.operType) {
                case "update":
                    this.getMethod(this.id).then((res) => {
                        this.form = res.data;
                        this.queryParams.product = this.form.product;
                        this.queryParams.version = this.form.version;
                        this.queryParams.module = this.form.model;
                    });
                default:
                    this.form = {
                        isOnline: "N",
                        status: "0",
                        priority: "0",
                    };
                    this.resetForm("addRef");
            }
        },

        afterSumbit() {
            this.$emit("afterSumbit");
        },

        beforeClose() {
            this.$emit("beforeClose");
        },

        /** 提交按钮事件 */
        submit() {
            this.$refs.addRef.validate((valid) => {
                if (valid) {
                    if (this.form.id != undefined) {
                        this.updateMethod(this.form).then((res) => {
                            this.$modal.msgSuccess("修改成功");
                            this.afterSumbit();
                        });
                    } else {
                        this.addMethod(this.form).then((res) => {
                            this.$modal.msgSuccess("新增成功");
                            this.afterSumbit();
                        });
                    }
                }
            });
        },

        /** 关闭按钮事件 */
        cancel() {
            this.beforeClose();
        },
    },
};
</script>
