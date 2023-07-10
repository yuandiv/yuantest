<script setup name="Switch">
import { Splitpanes, Pane } from 'splitpanes'
import 'splitpanes/dist/splitpanes.css'
import { getSwitch } from "@/api/tools";

const input = ref('');
const output = ref('')
const convertor = ref();
const loading = ref(false);
const switchOptions = [
  {
    value: 'dataFormat',
    label: '数据格式化',
    children: [
      {
        value: 'ipv42int',
        label: 'IPv4转十进制',
      },
      {
        value: 'int2ipv4',
        label: '十进制转IPv4',
      },
      {
        value: 'ipv62int',
        label: 'IPv6转十进制',
      },
    ],
  },
];

const data = reactive({
  queryParams: {
    input: input,
    convertor: convertor,
  },
});

const { queryParams } = toRefs(data);

/** 转换类型切换事件 */
function handleSelectChange(val) {
  convertor.value = val;
}

/** 转换按钮 */
function handleSwitch() {
  loading.value = true;
  getSwitch(queryParams.value).then(
    (res) => {
      loading.value = false;
      output.value = res.data
    }
  );
}
</script>

<template>
  <div class="app-container">
    <splitpanes class="default-theme" horizontal style="height: 800px">
      <pane>
        <el-card class="box-card" style="height:100%">
          <template #header>
            <div class="card-header">
              <span>输入</span>
            </div>
          </template>
          <el-input v-model="input" type="textarea" :rows="15" />
        </el-card>
      </pane>
      <pane>
        <el-card class="box-card" style="height:100%">
          <template #header>
            <div class="card-header">
              <span>输出</span>
              <div class="right-toolbar">
                <el-tree-select v-model="convertor" :data="switchOptions" check-strictly :render-after-expand="false"
                  placeholder="请选择转换模式" @change="handleSelectChange" />
                <el-button plain type="primary" @click="handleSwitch">运行</el-button>
              </div>
            </div>
          </template>
          <el-input v-model="output" type="textarea" :rows="15" />
        </el-card>
      </pane>
    </splitpanes>
  </div>
</template>

<style>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>