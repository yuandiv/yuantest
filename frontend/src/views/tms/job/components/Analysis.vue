<template>
    <y-dialog @close='emit("close")' width="1000px" append-to-body>
        <el-table :data="props.data" border style="width: 100%">
            <el-table-column label="序号" width="100" align="center" type="index" />
            <el-table-column prop="number" label="用例编号" />
            <el-table-column prop="name" label="用例名称" />
            <el-table-column prop="status" label="执行结果" width="100">
                <template #default="scope">
                    <dict-tag :options="tms_job_status" :value="scope.row.status" />
                </template>
            </el-table-column>
            <el-table-column prop="analysis" label="结果分析">
                <template #default="scope">
                    <y-select v-model="scope.row.analysis" placeholder="请选择问题类型" :options="tms_tc_analysis" />
                </template>
            </el-table-column>
            <el-table-column prop="remark" label="备注">
                <template #default="scope">
                    <el-input type="textarea" v-model="scope.row.remark"></el-input>
                </template>
            </el-table-column>
        </el-table>
        <template #footer>
            <div class="dialog-footer">
                <el-button type="primary" @click="submit">确定</el-button>
                <el-button @click='emit("close")'>取消</el-button>
            </div>
        </template>
    </y-dialog>
</template>

<script setup name="Analysis">
import useUserStore from '@/store/modules/user'
const { proxy } = getCurrentInstance();

const emit = defineEmits(['submited', 'close'])

const { tms_job_status, tms_tc_analysis } = proxy.useDict(
    "tms_job_status",
    "tms_tc_analysis",
);

const props = defineProps({
    data: { type: Array, default: undefined },
    updateJobLog: { type: Function, default: undefined },
});

/** 提交按钮事件 */
function submit() {
    try {
        useUserStore().getInfo().then((res) => {
            props.data.forEach(val => {
                val.analyser = res.data.user.id
                props.updateJobLog(val).then(() => {
                    proxy.$modal.msgSuccess("操作成功");
                    submited();
                })
            });
        })
    } catch (err) {
        proxy.$modal.msgError(`操作失败，失败原因请参考：${err}`)
    }
}

/** submited事件 */
function submited() {
    emit("submited");
    emit("close");
}
</script>
