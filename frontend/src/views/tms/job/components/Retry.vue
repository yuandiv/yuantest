<template>
    <y-dialog @close='emit("close")' width="1000px" append-to-body>
        <el-table ref="retryRef" :data="retryData" row-key="id" :tree-props="{ children: 'children' }"
            @selection-change="handleSelectionChange" @select="handleRowSelect" @select-all="handleSelectAll" border
            style="width: 100%">
            <el-table-column type="selection" width="55" />
            <el-table-column label="用例编号" prop="number" align="center" :show-overflow-tooltip="true" />
            <el-table-column label="用例名称" prop="name" align="center" :show-overflow-tooltip="true" />
            <el-table-column label="用例步骤" align="center">
                <el-table-column label="描述" prop="step" :show-overflow-tooltip="true" />
                <el-table-column label="预期值" prop="exp" :show-overflow-tooltip="true" />
                <el-table-column label="实际值" prop="actual" :show-overflow-tooltip="true">
                    <template #default="scope">
                        <span>{{ scope.row.actual }}</span>
                    </template>
                </el-table-column>
                <el-table-column label="结果" prop="result" align="center" width="80">
                    <template #default="scope">
                        <dict-tag :options="tms_tc_result" :value="scope.row.result" />
                    </template>
                </el-table-column>
            </el-table-column>
            <el-table-column label="执行结果" prop="status" align="center" width="100">
                <template #default="scope">
                    <dict-tag :options="tms_job_status" :value="scope.row.status" />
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

const ids = ref([]);
const multiple = ref(true);
const selected = ref([]);

const retryData = computed(() => {
    return proxy.handleTree(props.data, "id", "parent", "steps");
})

const { tms_job_status, tms_tc_result } = proxy.useDict(
    "tms_job_status",
    "tms_tc_result",
);

const props = defineProps({
    data: { type: Array, default: undefined },
    updateJobLog: { type: Function, default: undefined },
});



/**多选框选中数据操作 */
function handleSelectionChange(selection) {
    ids.value = selection.map((item) => item.id);
    multiple.value = !selection.length;
    selected.value = selection.map((item) => item);

}

/** 手动勾选数据行的CheckBox时触发的事件 */
function handleRowSelect(selection, row) {
    if (row.steps) {
        if (!row.isChecked) {
            row.steps.map((item) => {
                proxy.$refs.retryRef.toggleRowSelection(item, true);
                item.isChecked = true;
            });
            row.isChecked = true;
        } else {
            row.steps.map(() => {
                proxy.$refs.retryRef.toggleRowSelection(item, false);
                item.isChecked = false;
            });
            row.isChecked = false;
        }
    }
}

function handleSelectAll(selection) {
    console.log(selection)
    // proxy.$refs.retryRef.data.map(items => {
    //     console.log(items)
    //     if (items.steps) {
    //         if (!items.isChecked) {
    //             proxy.$refs.retryRef.toggleRowSelection(items, true);
    //             items.isChecked = true;
    //             items.steps.map((item) => {
    //                 proxy.$refs.retryRef.toggleRowSelection(item, true);
    //                 item.isChecked = true;
    //             });
    //         } else {
    //             proxy.$refs.retryRef.toggleRowSelection(items, false);
    //             items.isChecked = false;
    //             items.steps.map((item) => {
    //                 proxy.$refs.retryRef.toggleRowSelection(item, false);
    //                 item.isChecked = false;
    //             });
    //         }
    //     } else {
    //         if (!items.isChecked) items.isChecked = true;
    //         else items.isChecked = false;
    //     }
    // })
}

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
