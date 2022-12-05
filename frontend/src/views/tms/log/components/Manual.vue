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
        <el-table-column label="执行结果" prop="result">
          <template #default="scope">
            <dict-tag :options="tms_tc_result" :value="scope.row.result" />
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

const { tms_tc_result } = proxy.useDict(
  "tms_tc_result",
);

const records = ref([]);

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

const props = defineProps({
  id: { type: String, default: null },
  getMethod: { type: Function, default: undefined },
  listMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 打开对话框事件 */
function open() {
  props.getMethod(props.id).then((res) => {
    form.value = res.data;
    form.value.startTime = new Date().toISOString()
  });
  getList();
}

/** 获取历史结果 */
function getList() {
  props.listMethod({ id: props.id, status_gt: "0" }).then((res) => {
    records.value = res.data;
  });
}

/** 提交按钮事件 */
function submit() {
  form.value.status = '1'
  form.value.endTime = new Date().toISOString()
  // 统计执行结果
  form.value.result = '0'
  form.value.steps.forEach(val => {
    if (val.result == '1') {
      return form.value.result = '1';
    } else if (val.result == '2') {
      return form.value.result = '2';
    }
  })
  // 统计执行状态
  switch (form.value.result) {
    case '0':
      form.value.status = '3'
      break;
    case '1':
      form.value.status = '4'
      break;
    case '2':
      form.value.status = '5'
      break;
    default:
      form.value.status = '2'
      break;
  }
  props.updateMethod(form.value).then((res) => {
    proxy.$modal.msgSuccess("执行成功");
    emit('submited')
  });
}

</script>
