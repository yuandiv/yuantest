<template>
    <y-dialog @open="open" @close="emit('close')" width="800px" append-to-body>
        <el-form ref="closeReqRef" :model="form" :rules="rules" size="default" label-width="120px">
            <el-row>
                <el-col :span="12">
                    <el-form-item label="评审时间" prop="rtime">
                        <el-date-picker v-model="form.rtime" type="datetime" placeholder="请选择评审时间" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row>
                <el-col :span="12">
                    <el-form-item label="评审意见" prop="comment">
                        <y-select v-model="form.comment" placeholder="请选择评审意见" :options="pms_req_review" />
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
                <el-button type="warning" @click="reset">重置</el-button>
                <el-button @click="emit('close')">取消</el-button>
            </div>
        </template>
    </y-dialog>
</template>

<script setup name="ClReq">

const { proxy } = getCurrentInstance();
const { pms_req_review } =
    proxy.useDict(
        "pms_req_review",
    );

const emit = defineEmits(["submited", "close"]);

const data = reactive({
    form: {},
    rules: {
        rtime: [{ required: true, message: "需求评审时间不能为空", trigger: "blur" }],
        comment: [{ required: true, message: "需求评审意见不能为空", trigger: "blur" }],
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
    });
}

/** 重置Form方法 */
function reset() {
    form.value.close = "0"
    form.value.remark = ""
}

/** 提交按钮事件 */
function submit() {
    proxy.$refs["closeReqRef"].validate((valid) => {
        if (valid) {
            form.value.status = "3" // 将需求状态置为 “已关闭”
            props.updateMethod(form.value).then((res) => {
                proxy.$modal.msgSuccess("关闭成功");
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
