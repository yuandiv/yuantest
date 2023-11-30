<script setup name="Switch">
import { Splitpanes, Pane } from 'splitpanes';
import 'splitpanes/dist/splitpanes.css';
import { generalExecutor } from "@/api/tools";
import GenerateRule from "./components/GenerateRule";
import Cap2Json from './components/Cap2Json';


const { proxy } = getCurrentInstance()

const input = ref('');
const output = ref('')
const drawer = ref(false)
const execution = ref();
const loading = ref(false);

const keyword = computed(() => {
  return proxy.$refs.currentCompRef.form ? proxy.$refs.currentCompRef.form : undefined
})

const type = computed(() => {
  if (execution.value) {
    return switchOptions.map(
      item => item.children
    ).reduce((x, y) => { return x.concat(y) }, []
    ).find(item =>
      item.value == execution.value
    ).type
  } else { return null }
});

const component = computed(() => {
  if (execution.value) {
    return switchOptions.map(
      item => item.children
    ).reduce((x, y) => { return x.concat(y) }, []
    ).find(item =>
      item.value == execution.value
    ).component
  } else { return null }
});

const template = computed(() => {
  if (execution.value) {
    return switchOptions.map(
      item => item.children
    ).reduce((x, y) => { return x.concat(y) }, []
    ).find(item =>
      item.value == execution.value
    ).template
  } else { return null }
});

const switchOptions = [
  {
    value: 'dataFormatter',
    label: '数据格式化',
    children: [
      {
        value: 'ipv42int',
        label: 'ipv4->int',
        type: 'multiple',
        template: '["192.168.1.1", "192.168.1.2", "192.168.1.3"]'
      },
      {
        value: 'int2ipv4',
        label: 'int->ipv4',
        type: 'multiple',
        template: '[3232235777,3232235778,3232235779]'
      },
      {
        value: 'ipv62int',
        label: 'ipv6->int',
        type: 'multiple',
      },
      {
        value: 'str2hex',
        label: 'str->hex',
        type: 'multiple',
      },
      {
        value: 'hex2str',
        label: 'hex->str',
        type: 'multiple',
      },
      {
        value: 'time2int',
        label: 'time->int',
        type: 'multiple',
      },
      {
        value: 'science2int',
        label: 'science->int',
        type: 'multiple',
      },
    ],
  },
  {
    value: 'dataGenerater',
    label: '数据生成器',
    children: [
      {
        value: 'generate_rule',
        label: '规则生成',
        type: 'single',
        template: '<task rule_id="$id" rule_group="ip" rule_groupid="1"><![CDATA[ipff *@$sip:*$direc$dip:*]]></task>',
        component: GenerateRule
      }
    ],
  },
  {
    value: 'jsonManagement',
    label: '日志管理器',
    children: [
      {
        value: 'pcap2json',
        label: '日志生成',
        type: 'single',
        template: '["HTTP","FTP","TFTP"]/["xxx_001.pcap","xxx_002.pcap","xxx_003.pcap"]/["HTTP/xxx.pcap"]',
        component: Cap2Json
      }
    ],
  }
];



const data = reactive({
  queryParams: {
    type: 'single',
    input: input,
    execution: execution,
    keyword: undefined
  }
});

const { queryParams } = toRefs(data);

/** 转换类型切换事件 */
function handleSelectChange(val) {
  execution.value = val;
  input.value = template.value
};

function submit() {
  drawer.value = false
}

/** 转换按钮 */
function handleExecute() {
  if (queryParams.value.execution) {
    loading.value = true;
    queryParams.value.type = type
    queryParams.value.keyword = keyword
    generalExecutor(queryParams.value).then(
      (res) => {
        loading.value = false;
        output.value = res.data
        proxy.$modal.msgSuccess(res.msg)
      }
    ).catch(() => {
      loading.value = false;
    })
  } else {
    proxy.$modal.msgWarning("请选择运行模式")
  }
}
</script>

<template>
  <div class="app-container">
    <splitpanes class="default-theme" horizontal style="height: auto">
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
          <el-tree-select accordion v-model="execution" :data="switchOptions" :check-strictly="false"
            :render-after-expand="false" placeholder="请选择运行模式" @change="handleSelectChange" />
          <el-divider />
          <keep-alive>
            <component :is="component" ref="currentCompRef" />
          </keep-alive>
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
                <el-button plain type="primary" :loading="loading" @click="handleExecute">运行</el-button>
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