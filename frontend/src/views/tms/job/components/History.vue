<template>
    <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
        <el-table v-loading="loading" :data="records" border style="width: 100%">
            <el-table-column type="expand">
                <template #default="props">
                    <div m="4">
                        <el-table :data="props.row.steps" border>
                            <el-table-column label="序号" prop="id" />
                            <el-table-column label="步骤" prop="step" />
                            <el-table-column label="预期值" prop="exp" />
                            <el-table-column label="版本" prop="version" />
                            <el-table-column label="测试结果" prop="result">
                                <template #default="scope">
                                    <dict-tag :options="tms_tc_result" :value="scope.row.result" />
                                </template>
                            </el-table-column>
                            <el-table-column label="实际值" prop="actual" />
                        </el-table>
                    </div>
                </template>
            </el-table-column>
            <el-table-column label="开始执行时间" prop="run_time" />
            <el-table-column label="结束执行时间" prop="finished" />
            <el-table-column label="执行结果" prop="status">
                <template #default="scope">
                    <dict-tag :options="tms_job_status" :value="scope.row.status" />
                </template>
            </el-table-column>
        </el-table>
        <template #footer>
            <!--列表分页-->
            <pagination v-show="total > 0" :total="total" v-model:page="queryParams.page"
                v-model:limit="queryParams.limit" @pagination="getList" />
        </template>
    </y-dialog>
</template>

<script setup name="History">

const { proxy } = getCurrentInstance();

const emit = defineEmits(['close'])

const { tms_job_status, tms_tc_result } = proxy.useDict(
    "tms_job_status",
    "tms_tc_result",
);

const total = ref(0);
const loading = ref(false);
const records = ref([]);

const props = defineProps({
    id: { type: String, default: null },
    listTestRecord: { type: Function, default: undefined },
});

const data = reactive({
    queryParams: {
        testcase: undefined,
        page: 1,
        limit: 10,
    },
});

const { queryParams } = toRefs(data);

/** 打开对话框事件 */
function open() {
    getList();
}

/** 获取历史结果 */
function getList() {
    loading.value = true;
    queryParams.value.testcase = props.id
    props.listTestRecord(queryParams.value).then((res) => {
        records.value = res.data;
        total.value = res.total;
        loading.value = false;
    });
}
</script>
