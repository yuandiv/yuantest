<script setup name="Switch">
import { Splitpanes, Pane } from 'splitpanes'
import 'splitpanes/dist/splitpanes.css'
import { generalExecutor } from "@/api/tools";
import GenerateRule from "./components/GenerateRule"

const { proxy } = getCurrentInstance()

const input = ref('');
const output = ref('')
const drawer = ref(false)
const execution = ref();
const loading = ref(false);
const currentSettingCom = ref(null);
const switchOptions = [
  {
    value: 'dataFormatter',
    label: '数据格式化',
    children: [
      {
        value: 'ipv42int',
        label: 'ipv4->int',
      },
      {
        value: 'int2ipv4',
        label: 'int->ipv4',
      },
      {
        value: 'ipv62int',
        label: 'ipv6->int',
      },
      {
        value: 'str2hex',
        label: 'str->hex',
      },
      {
        value: 'hex2str',
        label: 'hex->str',
      },
      {
        value: 'time2int',
        label: 'time->int',
      },
      {
        value: 'science2int',
        label: 'science->int',
      },
    ],
  },
  {
    value: 'dataGenerater',
    label: '数据生成器',
    children: [
      {
        value: 'generate_rule',
        label: '规则生成'
      }
    ],
  }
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
  console.log(val)
  if (val == "general_rule") {
    currentSettingCom.value = GenerateRule
  }
  // switch (val) {
  //   case "general_rule":
  //     currentSettingCom.value = GenerateRule
  //     break;

  //   default:
  //     break;
  // }
  execution.value = val;
}

function submit() {
  drawer.value = false
}

/** 转换按钮 */
function handleExecute() {
  loading.value = true;
  if (queryParams.value.execution) {
    generalExecutor(queryParams.value).then(
      (res) => {
        loading.value = false;
        output.value = res.data
        proxy.$modal.msgSuccess(res.msg)
      }
    )
  } else {
    proxy.$modal.msgWarning("请选择运行模式")
  }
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
            <h2>运行参数设置</h2>
          </template>
          运行模式：
          <el-tree-select v-model="execution" :data="switchOptions" check-strictly :render-after-expand="false"
            placeholder="请选择运行模式" @change="handleSelectChange" />
          <el-divider />
          <GenerateRule v-if="execution == 'generate_rule'" />
          <template #footer>
            <div style="flex: auto">
              <el-button @click="drawer = false">取消</el-button>
              <el-button type="primary" @click="submit">确定</el-button>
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