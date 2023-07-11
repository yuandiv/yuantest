<script setup name="Switch">
import { Splitpanes, Pane } from 'splitpanes'
import 'splitpanes/dist/splitpanes.css'
import { generalExecutor } from "@/api/tools";
import DataFilter from "./components/DataFilter"


const input = ref('');
const output = ref('')
const drawer = ref(false)
const execution = ref();
const loading = ref(false);
const currentJobSetting = ref(null);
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
    execution: execution,
  }
});

const { queryParams } = toRefs(data);

/** 转换类型切换事件 */
function handleSelectChange(val) {
  execution.value = val;
}

/** 转换按钮 */
function handleExecute() {
  loading.value = true;
  generalExecutor(queryParams.value).then(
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
              <div class="right-toolbar">
                <el-button plain type="primary" @click="drawer = true">设置</el-button>
              </div>
            </div>
          </template>
          <el-input v-model="input" type="textarea" :rows="15" />
        </el-card>
        <el-drawer v-model="drawer" direction="rtl">
          <template #header>
            <h2>执行参数设置</h2>
          </template>
          执行模式：
          <el-tree-select v-model="execution" :data="switchOptions" check-strictly :render-after-expand="false"
            placeholder="请选择执行模式" @change="handleSelectChange" />
          <el-divider />
          <keep-alive>
            <component :is="currentJobSetting" ref="currentSettingRef"></component>
          </keep-alive>
          <template #footer>
            <div style="flex: auto">
              <el-button @click="drawer = false">取消</el-button>
              <el-button type="primary" @click="confirmClick">确定</el-button>
            </div>
          </template>
        </el-drawer>
      </pane>
      <pane>
        <el-card class="box-card" style="height:100%">
          <template #header>
            <div class="card-header">
              <span>输出</span>
              <div class="right-toolbar">
                <el-button plain type="primary" @click="handleExecute">运行</el-button>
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