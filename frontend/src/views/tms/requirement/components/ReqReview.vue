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
                        <y-select v-model="form.comment" placeholder="请选择评审意见" :options="pms_req_review"
                            @change="changeCommentOptions" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row v-if="seenOwner">
                <el-col :span="12">
                    <el-form-item label="负责人" prop="owner">
                        <y-select v-model="form.owner" placeholder="请选择负责人"
                            :options="proxy.initOptions(form.owner, form.owner_name)" :getOptions="listUser" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row v-if="seenPriority">
                <el-col :span="12">
                    <el-form-item label="优先级" prop="priority">
                        <y-select v-model="form.priority" placeholder="请选择优先级" :options="sys_priority_level" />
                    </el-form-item>
                </el-col>
            </el-row>
            <el-row v-if="seenClose">
                <el-col :span="12">
                    <el-form-item label="拒绝原因" prop="close">
                        <y-select v-model="form.close" placeholder="请选择拒绝原因" :options="pms_req_close" />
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

<script setup name="ClReq">
import { listUser } from "@/api/system/user";

const { proxy } = getCurrentInstance();
const { pms_req_review, sys_priority_level, pms_req_close } =
    proxy.useDict(
        "pms_req_review",
        "sys_priority_level",
        "pms_req_close"
    );

const emit = defineEmits(["submited", "close"]);

const seenOwner = ref(false);
const seenPriority = ref(false);
const seenClose = ref(false);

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

/** 评审结果选择事件*/
function changeCommentOptions(val) {
    switch (val) {
        case '1': //有待明确
            seenOwner.value = true
            seenPriority.value = false
            seenClose.value = false
            break;
        case '2': //撤销变更
            form.value.status = "2" // 将需求状态置为 “激活”
            seenOwner.value = false
            seenPriority.value = false
            seenClose.value = true
            break;
        case '3': //拒绝
            form.value.status = "4" // 将需求状态置为 “已关闭”
            seenOwner.value = false
            seenPriority.value = false
            seenClose.value = true
            break;
        default: //确认通过
            form.value.status = "2" // 将需求状态置为 “激活”
            seenOwner.value = true
            seenPriority.value = true
            seenClose.value = false
            break;
    }
}

/** 提交按钮事件 */
function submit() {
    proxy.$refs["closeReqRef"].validate((valid) => {
        if (valid) {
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
