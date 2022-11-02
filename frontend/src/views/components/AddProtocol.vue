<template>
    <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
        <el-form ref="addProRef" :model="form" :rules="rules" :label-position="labelPosition" size="default"
            label-width="120px">
            <el-form-item label="协议名称" prop="name">
                <el-input v-model="form.name" placeholder="请输入协议名称" />
            </el-form-item>
            <el-form-item label="协议描述" prop="desc">
                <el-input v-model="form.desc" placeholder="请输入协议描述" />
            </el-form-item>
            <el-form-item label="状态" prop="status">
                <y-radio v-model="form.status" :options="this.dicts['sys_normal_disable']" />
            </el-form-item>
            <el-form-item label="备注" prop="remark">
                <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"></el-input>
            </el-form-item>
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
import { listUser } from "@/api/system/user";

export default {
    name: "AddPro",
    components: {},
    data() {
        const rules = {
            name: [{ required: true, message: "协议名称不能为空", trigger: "blur" }],
            desc: [{ required: true, message: "协议类型不能为空", trigger: "blur" }],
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
                    };
                    this.resetForm("addProRef");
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
            this.$refs.addProRef.validate((valid) => {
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
    mounted() {
        console.log(this.dicts["pms_product_type"]);
    },
};
</script>
  