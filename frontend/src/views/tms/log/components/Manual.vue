<template>
  <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
    <div style="border: 1px solid var(--el-border-color);padding: 10px;">
      <div>
        <h3><strong>预置条件</strong></h3>
        <h4>{{ form.precondition }}</h4>
      </div>
      <div>
        <h3><strong>操作步骤</strong></h3>
        <el-table :data="form.steps" border style="width: 100%">
          <el-table-column prop="id" label="编号" width="100" align="center" />
          <el-table-column prop="step" label="步骤" />
          <el-table-column prop="exp" label="预期" />
          <el-table-column prop="result" label="测试结果">
            <template #default="scope">
              <y-select v-model="scope.row.result" placeholder="请选择执行结果" :options="tms_tc_result" />
            </template>
          </el-table-column>
          <el-table-column prop="actual" label="实际值">
            <template #default="scope">
              <el-input type="textarea" v-model="scope.row.actual"></el-input>
            </template>
          </el-table-column>
        </el-table>
      </div>
    </div>
    <div>
      <h3><strong>执行历史</strong></h3>
      <el-table :data="records" border style="width: 100%">
        <el-table-column type="expand">
          <template #default="props">
            <div m="4">
              <el-table :data="props.row.steps" border>
                <el-table-column label="编号" prop="id" />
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
        <el-table-column label="开始执行时间" prop="startTime" />
        <el-table-column label="结束执行时间" prop="endTime" />
        <el-table-column label="执行结果" prop="status">
          <template #default="scope">
            <dict-tag :options="tms_job_status" :value="scope.row.status" />
          </template>
        </el-table-column>
      </el-table>
    </div>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确定</el-button>
        <el-button @click='emit("close")'>取消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="AuBug">

const { proxy } = getCurrentInstance();

const emit = defineEmits(['submited', 'close'])

const { tms_job_status, tms_tc_result } = proxy.useDict(
  "tms_job_status",
  "tms_tc_result",
);

const records = ref([]);
const testcase = ref();

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

const props = defineProps({
  id: { type: String, default: null },
  getTestLog: { type: Function, default: undefined },
  getJobLog: { type: Function, default: undefined },
  listTestLog: { type: Function, default: undefined },
  listTestRecord: { type: Function, default: undefined },
  updateTestLog: { type: Function, default: undefined },
  updateJobLog: { type: Function, default: undefined },
});

/** 打开对话框事件 */
function open() {
  props.getTestLog(props.id).then((res) => {
    form.value = res.data;
    testcase.value = res.data.testcase
    // 获取用例开始执行时间
    form.value.startTime = new Date().toISOString()
  }).then(() => {
    getList();
  })

}

/** 获取历史结果 */
function getList() {
  props.listTestRecord({ 'testcase': testcase.value }).then((res) => {
    records.value = res.data;
  });
}

/** 根据步骤结果，计算用例执行结果 */
function getCaseStatus(val) {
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
  // 获取用例执行完成时间
  form.value.endTime = new Date().toISOString()
  // 统计执行结果
  form.value.result = '0'
  form.value.steps.forEach((val) => {
    if (val.result == '1') {
      return form.value.result = '1';
    } else if (val.result == '2') {
      return form.value.result = '2';
    }
  })
  // 统计执行状态
  form.value.status = getCaseStatus(form.value.result);
  props.updateTestLog(form.value).then(() => {
    props.getJobLog(form.value.joblog).then((res) => {
      form.value = res.data;
    }).then(() => {
      const tcCount = form.value.tcs.length;
      // 如果任务尚未完成，更新任务执行进度
      if (form.value.percentage < 100) {
        form.value.percentage = ((tcCount * (form.value.percentage / 100) + 1) / tcCount) * 100
      }
      if (form.value.percentage >= 100) {
        // 更新任务执行结束时间
        form.value.endTime = new Date().toISOString()
        // 更新任务执行状态
        props.listTestLog({ joblog: form.value.joblog }).then((res) => {
          res.data.forEach((val) => {
            if (val.status == '4') {
              console.log('++++++++++++++')
              form.value.status = val.status
              console.log(form.value.status)
              return
            }
          })
        }).then(
          props.updateJobLog(form.value).then(() => {
            proxy.$modal.msgSuccess("执行成功");
            emit('submited')
          })
        )
      }

      // nextTick(() => {
      //   console.log('------------start-----------------')
      //   console.log(form.value.status)
      //   console.log('---end')
      //   props.updateJobLog(form.value).then(() => {
      //     proxy.$modal.msgSuccess("执行成功");
      //     emit('submited')
      //   })
      // });
    })
  });
}

</script>
