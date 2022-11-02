<template>
    <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" :label-position="labelPosition" size="default"
            label-width="120px">
            <el-row>
                <el-col :span="24">
                    <el-form-item label="用例名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入用例名称" clearable />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="用例编号" prop="number">
                        <el-input v-model="form.number" placeholder="请输入用例编号" clearable />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="所属产品" prop="product">
                        <y-select v-model="form.product" placeholder="请选择所属产品" :options="
                            this.operType === 'update'
                                ? this.initOptions(this.form.product, this.form.product_name)
                                : []
                        " :getOptions="listProduct" type="api" @change="changeProductOptions" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="所属模块" prop="module">
                        <y-select v-model="form.module" placeholder="请选择所属模块" :options="
                            this.operType === 'update'
                                ? this.initOptions(this.form.module, this.form.module_name)
                                : []
                        " :getOptions="listModule" type="api" @change="changeModuleOptions" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="用例类型" prop="type">
                        <y-select v-model="form.type" placeholder="请选择优先级" :options="this.dicts['tms_tc_type']" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="用例级别" prop="level">
                        <y-select v-model="form.level" placeholder="请选择用例级别"
                            :options="this.dicts['sys_priority_level']" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="适用阶段" prop="stage">
                        <y-select v-model="form.stage" placeholder="请选择适用阶段" :options="this.dicts['tms_tc_stage']" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="是否可自动化" prop="isauto">
                        <y-radio v-model="form.isauto" :options="this.dicts['sys_yes_no']" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="状态" prop="status">
                        <y-radio v-model="form.status" :options="this.dicts['sys_normal_disable']" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="关联需求" prop="reqs">
                        <y-select v-model="form.reqs" placeholder="请选择关联需求" :options="
                            this.operType === 'update'
                                ? this.initOptions(this.form.reqs, this.form.reqs_name)
                                : []
                        " :getOptions="listRequirement" type="api" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="预置条件" prop="precondition">
                        <el-input v-model="form.precondition" placeholder="请输入预置条件" type="textarea" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="自动化参数" prop="params">
                        <el-input v-model="form.params" placeholder="请输入自动化参数" type="textarea" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="操作步骤" prop="steps">
                        <el-input v-model="form.steps" placeholder="请输入操作步骤" type="textarea" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="预期结果" prop="expcet">
                        <el-input v-model="form.expcet" placeholder="请输入预期结果" type="textarea" />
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
import { listModule } from "@/api/pms/module";
import { listRequirement } from "@/api/pms/requirement";
import { listUser } from "@/api/system/user";

export default {
    name: "AddCase",
    components: {},
    data() {
        const rules = {
            number: [
                { required: true, message: "用例编号不能为空", trigger: "blur" },
            ],
            name: [
                { required: true, message: "用例名称不能为空", trigger: "blur" },
            ],
            product: [
                { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            version: [
                { required: true, message: "版本名称不能为空", trigger: "blur" },
            ],
            module: [
                { required: true, message: "模块名称不能为空", trigger: "blur" },
            ],
            level: [
                { required: true, message: "用例类型不能为空", trigger: "blur" },
            ],
            stage: [
                { required: true, message: "适用阶段不能为空", trigger: "blur" },
            ],
            isauto: [
                { required: true, message: "是否可自动化不能为空", trigger: "blur" },
            ],
            status: [
                { required: true, message: "需求描述不能为空", trigger: "blur" },
            ],
            desc: [
                { required: true, message: "用例描述不能为空", trigger: "blur" },
            ],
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
            listProduct: listProduct,
            listRequirement: listRequirement,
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
                        isauto: "Y",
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
  