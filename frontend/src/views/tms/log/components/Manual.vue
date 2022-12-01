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
      <el-table :data="tableData" border style="width: 100%">
        <el-table-column type="expand">
          <template #default="props">
            <div m="4">
              <el-table :data="props.row.family" border>
                <el-table-column label="编号" prop="name" />
                <el-table-column label="步骤" prop="state" />
                <el-table-column label="预期值" prop="city" />
                <el-table-column label="版本" prop="address" />
                <el-table-column label="测试结果" prop="zip" />
                <el-table-column label="实际值" prop="zip" />
              </el-table>
            </div>
          </template>
        </el-table-column>
        <el-table-column label="开始执行时间" prop="date" />
        <el-table-column label="结束执行时间" prop="date" />
        <el-table-column label="执行结果" prop="name" />
      </el-table>
    </div>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确定</el-button>
        <!-- <el-button type="warning" @click="reset">重置</el-button> -->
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

const tableData = [
  {
    date: '2016-05-03',
    name: 'Tom',
    state: 'California',
    city: 'San Francisco',
    address: '3650 21st St, San Francisco',
    zip: 'CA 94114',
    family: [
      {
        name: 'Jerry',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Spike',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Tyke',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
    ],
  },
  {
    date: '2016-05-02',
    name: 'Tom',
    state: 'California',
    city: 'San Francisco',
    address: '3650 21st St, San Francisco',
    zip: 'CA 94114',
    family: [
      {
        name: 'Jerry',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Spike',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Tyke',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
    ],
  },
  {
    date: '2016-05-04',
    name: 'Tom',
    state: 'California',
    city: 'San Francisco',
    address: '3650 21st St, San Francisco',
    zip: 'CA 94114',
    family: [
      {
        name: 'Jerry',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Spike',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Tyke',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
    ],
  },
  {
    date: '2016-05-01',
    name: 'Tom',
    state: 'California',
    city: 'San Francisco',
    address: '3650 21st St, San Francisco',
    zip: 'CA 94114',
    family: [
      {
        name: 'Jerry',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Spike',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Tyke',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
    ],
  },
  {
    date: '2016-05-08',
    name: 'Tom',
    state: 'California',
    city: 'San Francisco',
    address: '3650 21st St, San Francisco',
    zip: 'CA 94114',
    family: [
      {
        name: 'Jerry',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Spike',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Tyke',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
    ],
  },
  {
    date: '2016-05-06',
    name: 'Tom',
    state: 'California',
    city: 'San Francisco',
    address: '3650 21st St, San Francisco',
    zip: 'CA 94114',
    family: [
      {
        name: 'Jerry',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Spike',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Tyke',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
    ],
  },
  {
    date: '2016-05-07',
    name: 'Tom',
    state: 'California',
    city: 'San Francisco',
    address: '3650 21st St, San Francisco',
    zip: 'CA 94114',
    family: [
      {
        name: 'Jerry',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Spike',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
      {
        name: 'Tyke',
        state: 'California',
        city: 'San Francisco',
        address: '3650 21st St, San Francisco',
        zip: 'CA 94114',
      },
    ],
  },
]

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

const props = defineProps({
  id: { type: String, default: null },
  getMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 打开对话框事件 */
function open() {
  props.getMethod(props.id).then((res) => {
    form.value = res.data;
  });
}

/** 提交按钮事件 */
function submit() {
  props.updateMethod(form.value).then((res) => {
    console.log(form.value)
    proxy.$modal.msgSuccess("执行成功");
    emit('submited')
  });
}
</script>
