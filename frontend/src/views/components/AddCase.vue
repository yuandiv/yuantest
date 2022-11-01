<template>
    <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" :label-position="labelPosition" size="default"
            label-width="120px">
            <el-row :gutter="10" v-for="row in rows">
                <el-col :span="24 / row.length" v-for="col in row">
                    <el-form-item :label="col.label" :prop="col.prop">
                        <y-select v-if="col.component === 'Select'" v-model="form[col.prop]"
                            :placeholder="col.placeholder" :options="col.options" :type="col.type"
                            :getOptions="col.getOptions" :params="this.queryParams" @change="col.change"
                            :multiple="col.multiple" />
                        <y-radio v-else-if="col.component === 'Radio'" v-model="form[col.prop]"
                            :options="col.options" />
                        <el-date-picker v-else-if="col.component === 'DatePicker'" v-model="form[col.prop]"
                            :type="col.type" :placeholder="col.placeholder" :default-time="col.defaultTime"
                            style="width: 100%" />
                        <el-input v-else="col.component === 'Input'" v-model="form[col.prop]" :type="col.type"
                            :placeholder="col.placeholder" />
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
import { listRequirement } from "@/api/pms/requirement";
import { listTestCase } from "@/api/tms/testcase";
import { listUser } from "@/api/system/user";
import YDialog from "@/components/YDialog";
import YSelect from "@/components/YSelect";
import YRadio from "@/components/YRadio";

export default {
    name: "AddCase",
    components: { YDialog, YSelect, YRadio },
    data() {
        const rows = [
            [
                {
                    label: "用例名称",
                    prop: "name",
                    component: "Input",
                    placeholder: "请输入用例名称",
                },
            ],
            [
                {
                    label: "用例编号",
                    prop: "number",
                    component: "Input",
                    placeholder: "请输入用例编号",
                },
                {
                    label: "所属产品",
                    prop: "product",
                    component: "Select",
                    placeholder: "请选择所属产品",
                    options: this.operType === "update" ? this.initOptions(
                        this.form.product,
                        this.form.product_name
                    ) : [],
                    getOptions: listProduct,
                    change: this.changeProductOptions,
                },
            ],
            [
                {
                    label: "所属模块",
                    prop: "module",
                    component: "Select",
                    placeholder: "请选择所属模块",
                    options: this.operType === "update" ? this.initOptions(
                        this.form.version,
                        this.form.version_name
                    ) : [],
                    getOptions: listModule,
                    change: this.changeModuleOptions,
                },
                {
                    label: "用例类型",
                    prop: "type",
                    component: "Select",
                    type: 'dict',
                    placeholder: "请选择用例类型",
                    options: this.dicts["tms_tc_type"],
                },
            ],
            [
                {
                    label: "用例级别",
                    prop: "level",
                    component: "Select",
                    type: 'dict',
                    placeholder: "请选择用例级别",
                    options: this.dicts["sys_priority_level"],
                },
                {
                    label: "适用阶段",
                    prop: "stage",
                    component: "Select",
                    type: 'dict',
                    placeholder: "请选择适用阶段",
                    options: this.dicts["tms_tc_stage"],
                },
            ],
            [
                {
                    label: "是否可自动化",
                    prop: "isauto",
                    component: "Radio",
                    options: this.dicts["sys_yes_no"],
                },
                {
                    label: "状态",
                    prop: "status",
                    component: "Radio",
                    options: this.dicts["sys_normal_disable"],
                },
            ],
            [
                {
                    label: "关联需求",
                    prop: "reqs",
                    component: "Select",
                    placeholder: "请选择关联需求",
                    multiple: true,
                    getOptions: listRequirement,
                },
            ],
            [
                {
                    label: "预置条件",
                    prop: "precondition",
                    component: "Input",
                    type: "textarea",
                    placeholder: "请输入预置条件",
                },
            ],
            [
                {
                    label: "自动化参数",
                    prop: "params",
                    component: "Input",
                    type: "textarea",
                    placeholder: "请输入自动化参数",
                },
            ],
            [
                {
                    label: "用例步骤",
                    prop: "steps",
                    component: "Input",
                    type: "textarea",
                    placeholder: "请输入用例步骤",
                },
            ],
            [
                {
                    label: "备注",
                    prop: "remark",
                    component: "Input",
                    type: "textarea",
                    placeholder: "请输入内容",
                },
            ],
        ];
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
            rows: rows,
            rules: rules,
            labelPosition: "top",
            queryParams: queryParams,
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
  