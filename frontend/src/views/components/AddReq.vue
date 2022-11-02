<template>
    <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
        <el-form ref="addRef" :model="form" :rules="rules" :label-position="labelPosition" size="default"
            label-width="120px">
            <el-row>
                <el-col :span="24">
                    <el-form-item label="需求名称" prop="name">
                        <el-input v-model="form.name" placeholder="请输入需求名称" clearable />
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
                    <el-form-item label="负责人" prop="owner">
                        <y-select v-model="form.owner" placeholder="请选择所负责人" :options="
                            this.operType === 'update'
                                ? this.initOptions(this.form.owner, this.form.owner_name)
                                : []
                        " :getOptions="listUser" type="api" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="优先级" prop="priority">
                        <y-select v-model="form.priority" placeholder="请选择优先级"
                            :options="this.dicts['sys_priority_level']" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="需求来源" prop="cfrom">
                        <y-select v-model="form.cfrom" placeholder="请选择需求来源" :options="this.dicts['pms_req_cfrom']" />
                    </el-form-item>
                </el-col>
                <el-col :span="12">
                    <el-form-item label="需求分类" prop="type">
                        <y-select v-model="form.type" placeholder="请选择需求分类" :options="this.dicts['pms_req_type']" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row :gutter="10">
                <el-col :span="12">
                    <el-form-item label="父需求" prop="parent">
                        <y-select v-model="form.parent" placeholder="请选择父需求" :options="
                            this.operType === 'update'
                                ? this.initOptions(this.form.parent, this.form.parent_name)
                                : []
                        " :getOptions="listRequirement" type="api" />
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
                    <el-form-item label="需求描述" prop="desc">
                        <el-input v-model="form.desc" placeholder="请输入备注信息" type="textarea" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="24">
                    <el-form-item label="验收标准" prop="criteria">
                        <el-input v-model="form.criteria" placeholder="请输入备注信息" type="textarea" />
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
    name: "AddReq",
    components: {},
    data() {
        const rules = {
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
