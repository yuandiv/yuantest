<template>
    <y-dialog @open="open" @close="emit('close')" width="800px" append-to-body>
        <el-form ref="closeReqRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col :span="24">
                    <el-form-item label="评审人" prop="reviewer">
                        <y-select v-model="form.reviewer" placeholder="请选择评审人" :options="
                            form.reviewer
                                ? proxy.initOptions(form.reviewer, form.reviewer_name)
                                : []
                        " :getOptions="listUser" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col>
                    <el-form-item label="备注" prop="desc">
                        <el-input v-model="form.remark" placeholder="请输入备注信息" type="textarea" />
                    </el-form-item>
                </el-col>
            </el-row>

        </el-form>
        <template #footer>
            <div class="dialog-footer">
                <el-button type="primary" @click="submit">确定</el-button>
                <el-button @click="emit('close')">取消</el-button>
            </div>
        </template>
    </y-dialog>
</template>

<script setup name="ReviewerSelect">
import { listUser } from "@/api/system/user";

const { proxy } = getCurrentInstance();

const emit = defineEmits(["submited", "close"]);

const data = reactive({
    form: {},
    rules: {
        reviewer: [{ required: true, message: "需求评审人不能为空", trigger: "blur" }],
    },
});

const { form, rules } = toRefs(data);

const props = defineProps({
    id: { type: String, default: "" },
    getMethod: { type: Function, default: undefined },
    updateMethod: { type: Function, default: undefined },
});

/** 打开对话框事件 */
function open() {
    props.getMethod(props.id).then((res) => {
        form.value = res.data;
        form.value.reviewer = null
    });
}

/** 提交按钮事件 */
function submit() {
    proxy.$refs["closeReqRef"].validate((valid) => {
        if (valid) {
            form.value.status = "1" // 将需求状态置为 “评审中”
            props.updateMethod(form.value).then((res) => {
                proxy.$modal.msgSuccess("添加评审人成功");
                submited()
            });
        }
    });
}

/** submited事件 */
function submited() {
    emit('submited')
    emit('close')
}
</script>
