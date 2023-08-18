<template>
  <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
    <div style="border: 1px solid var(--el-border-color);padding: 10px;">
      <div>
        <h3><strong>预置条件</strong></h3>
        <h4>{{ form.precondition }}</h4>
      </div>
      <div>
        <h3><strong>操作步骤</strong></h3>
        <el-table v-loading="loading" :data="form.steps" border style="width: 100%">
          <el-table-column prop="id" label="序号" width="100" align="center" />
          <el-table-column prop="step" label="步骤" />
          <el-table-column prop="exp" label="预期" />
          <el-table-column prop="pcap" label="样本数据" v-if="['8', '9', '10', '11'].includes(form.type)" />
          <el-table-column prop="rule" label="样本规则" v-if="['9', '10', '11'].includes(form.type)" />
          <el-table-column prop="result" label="测试结果">
            <template #default="scope">
              <y-select v-model="scope.row.result" placeholder="请选择执行结果" :options="tms_tc_result" />
            </template>
          </el-table-column>
          <el-table-column prop="actual" label="实际值">
            <template #default="scope">
              <el-input v-model="scope.row.actual" type="textarea" :rows="1" />
            </template>
          </el-table-column>
        </el-table>
      </div>
    </div>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确定</el-button>
        <el-button @click='emit("close")'>取消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="Manual">
import useUserStore from '@/store/modules/user'
const { proxy } = getCurrentInstance();

const emit = defineEmits(['submited', 'close'])

const { tms_tc_result } = proxy.useDict(
  "tms_tc_result",
);

const loading = ref(false);

const data = reactive({
  form: {},
  queryParams: {
    job: undefined,
    job_execution: undefined,
    nopaginate: true
  },
});

const { queryParams, form } = toRefs(data);

const props = defineProps({
  id: { type: String, default: null },
  updateJob: { type: Function, default: undefined },
  getJobLog: { type: Function, default: undefined },
  listJobLog: { type: Function, default: undefined },
  updateJobLog: { type: Function, default: undefined },
  updateExecutionJob: { type: Function, default: undefined },
});

/** 打开对话框事件 */
function open() {
  loading.value = true
  props.getJobLog(props.id).then((res) => {
    form.value = res.data;
    // 获取用例开始执行时间
    form.value.run_time = new Date(+new Date() + 8 * 3600 * 1000).toISOString()
    // 初始化执行结果
    form.value.steps.some((val) => {
      val.result = null
    })
    queryParams.value.job = form.value.job.id
    queryParams.value.job_execution = form.value.job_execution.id
    loading.value = false
  });
}

/** 根据步骤结果，计算用例执行结果 */
function changeCaseResultToStatus(val) {
  var rs = '1'
  switch (val) {
    case '0':
      rs = '3'
      break;
    case '1':
      rs = '4'
      break;
    case '2':
      rs = '5'
      break;
    default:
      rs = '2'
      break;
  }
  return rs
}

/** 提交按钮事件 */
function submit() {
  form.value.result = '0'
  const stepUnFinishedList = ref([]);
  // 根据各步骤的执行结果，计算用例的执行结果
  form.value.steps.some((val) => {
    if (val.result == null || val.result === '') {
      stepUnFinishedList.value.push(val.step)
    } else {
      if (val.result == '2' || val.result == '1') {
        return form.value.result = val.result
      }
    }
  })
  if (stepUnFinishedList.value.length != 0) {
    proxy.$modal.msgWarning(`步骤"${stepUnFinishedList.value}"，尚未执行`)
  } else {
    loading.value = true
    // 将用例执行结果，转换为用例执行状态
    form.value.status = changeCaseResultToStatus(form.value.result);
    // 获取用例执行完成时间
    form.value.finished = new Date(+new Date() + 8 * 3600 * 1000).toISOString()

    // 更新用例执行记录
    const newJobLog = form.value
    newJobLog.job = newJobLog.job.id
    newJobLog.job_execution = newJobLog.job_execution.id
    useUserStore().getInfo().then((res) => {
      newJobLog.executor = res.data.user.id
      props.updateJobLog(newJobLog).then(() => {
        props.listJobLog(queryParams.value).then(res => {
          let finish = 0
          res.data.forEach(tc => {
            if ('345'.indexOf(tc.status) != -1) {
              finish = finish + 1
            }
          })
          let percentage = (finish / res.total * 100).toFixed(0)
          // 更新任务进度和状态
          if (percentage < 100) {
            props.updateJob({ 'id': queryParams.value.job, 'percentage': percentage, 'partial': true }).then(() => {
              loading.value = false
              proxy.$modal.msgSuccess("执行成功");
              submited();
            })
          } else {
            const finished = new Date(+new Date() + 8 * 3600 * 1000).toISOString()
            props.updateJob({ 'id': queryParams.value.job, 'percentage': percentage, 'finished': finished, 'status': '3', 'partial': true }).then(() => {
              props.updateExecutionJob({ 'id': queryParams.value.job_execution, 'finished': finished, 'status': '3', 'partial': true }).then(() => {
                loading.value = false
                proxy.$modal.msgSuccess("执行成功");
                submited()
              })
            })
          }
        })
      })
    })
  }
}

/** submited事件 */
function submited() {
  emit("submited");
  emit("close");
}
</script>
