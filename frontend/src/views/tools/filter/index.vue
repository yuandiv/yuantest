<script setup name="Switch">
import { Splitpanes, Pane } from 'splitpanes'
import 'splitpanes/dist/splitpanes.css'
import { getSwitch } from "@/api/tools";

const input = ref('');
const output = ref('')
const paneSize = ref(50);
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
  form: {
    name: 'aaa'
  },
  queryParams: {
    input: input,
    convertor: convertor,
  },
  rules: {
    name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
    product: [{ required: true, message: "所属产品不能为空", trigger: "blur" }],
    version: [{ required: true, message: "影响版本不能为空", trigger: "blur" }],
    module: [{ required: true, message: "所属模块不能为空", trigger: "blur" }],
    type: [{ required: true, message: "缺陷类型不能为空", trigger: "blur" }],
    gravity: [{ required: true, message: "严重性不能为空", trigger: "blur" }],
    priority: [{ required: true, message: "优先级不能为空", trigger: "blur" }],
    finished_expect: [
      { required: true, message: "期望解决时间不能为空", trigger: "blur" },
    ],
    towner: [
      { required: true, message: "测试负责人不能为空", trigger: "blur" },
    ],
    downer: [
      { required: true, message: "开发负责人不能为空", trigger: "blur" },
    ],
    tcs: [{ required: true, message: "关联用例不能为空", trigger: "blur" }],
    is_online: [
      { required: true, message: "是否线上缺陷不能为空", trigger: "blur" },
    ],
    desc: [{ required: true, message: "缺陷描述不能为空", trigger: "blur" }],
  },
});

const { queryParams, form, rules } = toRefs(data);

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
    <splitpanes class="default-theme" style="height: 800px">
      <pane>
        <el-card class="box-card" style="height:100%">
          <el-form ref="addRef" :model="form" :rules="rules" size="default" label-position="top" label-width="120px">
            <el-row :gutter="10">
              <el-col :span="12">
                <el-form-item label="源IP" prop="sip">
                  <el-input v-model="form.sip" placeholder="请输入源IP" clearable />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="源IP随机范围" prop="sipRange">
                  <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row :gutter="10">
              <el-col :span="12">
                <el-form-item label="目的IP" prop="sip">
                  <el-input v-model="form.sip" placeholder="请输入目的IP" clearable />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="目的IP随机范围" prop="sipRange">
                  <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row :gutter="10">
              <el-col :span="12">
                <el-form-item label="源端口" prop="sip">
                  <el-input v-model="form.sip" placeholder="请输入源端口" clearable />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="源端口随机范围" prop="sipRange">
                  <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row :gutter="10">
              <el-col :span="12">
                <el-form-item label="目的端口" prop="sip">
                  <el-input v-model="form.sip" placeholder="请输入目的端口" clearable />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="目的端口随机范围" prop="sipRange">
                  <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row :gutter="10">
              <el-col :span="12">
                <el-form-item label="源掩码" prop="sip">
                  <el-input v-model="form.sip" placeholder="请输入源掩码" clearable />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="源掩码随机范围" prop="sipRange">
                  <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row :gutter="10">
              <el-col :span="12">
                <el-form-item label="目的掩码" prop="sip">
                  <el-input v-model="form.sip" placeholder="请输入目的掩码" clearable />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="目的掩码随机范围" prop="sipRange">
                  <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row :gutter="10">
              <el-col :span="12">
                <el-form-item label="协议号" prop="sip">
                  <el-input v-model="form.sip" placeholder="请输入协议号" clearable />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="协议号随机范围" prop="sipRange">
                  <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row :gutter="10">
              <el-col :span="12">
                <el-form-item label="方向" prop="sip">
                  <el-input v-model="form.sip" placeholder="请输入方向" clearable />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="方向随机范围" prop="sipRange">
                  <el-input v-model="form.sipRange" placeholder="请输入随机范围" clearable />
                </el-form-item>
              </el-col>
            </el-row>
            <!-- <el-row>
            <el-col :span="12">
              <el-form-item label="所属产品" prop="product">
                <y-select v-model="form.product" placeholder="请选择所属产品" :getOptions="listProduct"
                  @change="changeProductOptions" />
              </el-form-item>
            </el-col>
            <el-col :span="12">
              <el-form-item label="所属模块" prop="module">
                <tree-select v-model="form.module" placeholder="请选择所属模块" :getOptions="treeselect" :params="queryParams"
                  @change="changeModuleOptions" :props="{ value: 'id', label: 'name', children: 'children' }" />
              </el-form-item>
            </el-col>
          </el-row>
          <el-row>
            <el-col :span="12">
              <el-form-item label="影响版本" prop="version">
                <y-select v-model="form.version" placeholder="请选择影响版本" :getOptions="listVersion" :params="queryParams" />
              </el-form-item>
            </el-col>
            <el-col :span="12">
              <el-form-item label="缺陷类型" prop="type">
                <y-select v-model="form.type" placeholder="请选择缺陷类型" :options="tms_bug_type" />
              </el-form-item>
            </el-col>
          </el-row>
          <el-row>
            <el-col :span="12">
              <el-form-item label="严重性" prop="gravity">
                <y-select v-model="form.gravity" placeholder="请选择严重性" :options="sys_gravity_level" />
              </el-form-item>
            </el-col>
            <el-col :span="12">
              <el-form-item label="优先级" prop="priority">
                <y-select v-model="form.priority" placeholder="请选择优先级" :options="sys_priority_level" />
              </el-form-item>
            </el-col>
          </el-row>
          <el-row>
            <el-col :span="12">
              <el-form-item label="测试负责人" prop="towner">
                <y-select v-model="form.towner" placeholder="请选择测试负责人" :getOptions="listUser" />
              </el-form-item>
            </el-col>
            <el-col :span="12">
              <el-form-item label="开发负责人" prop="downer">
                <y-select v-model="form.downer" placeholder="请选择开发负责人" :getOptions="listUser" />
              </el-form-item>
            </el-col>
          </el-row>
          <el-row>
            <el-col :span="12">
              <el-form-item label="期望解决时间" prop="finished_expect">
                <el-date-picker v-model="form.finished_expect" type="datetime" placeholder="请选择期望解决时间"
                  style="width: 100%" />
              </el-form-item>
            </el-col>
            <el-col :span="12">
              <el-form-item label="是否线上缺陷" prop="is_online">
                <y-radio v-model="form.is_online" :options="sys_yes_no" />
              </el-form-item>
            </el-col>
          </el-row>
          <el-row>
            <el-col>
              <el-form-item label="关联用例" prop="tcs">
                <y-select v-model="form.tcs" placeholder="请选择关联用例" :getOptions="listTestCase" :params="queryParams"
                  multiple />
              </el-form-item>
            </el-col>
          </el-row>
          <el-row>
            <el-col>
              <el-form-item label="缺陷描述" prop="desc">
                <editor v-model="form.desc" editorId="bugDesc" placeholder="请输入缺陷描述" />
              </el-form-item>
            </el-col>
          </el-row>
          <el-row>
            <el-col>
              <el-form-item label="备注" prop="remark">
                <editor v-model="form.remark" editorId="bugRemark" placeholder="请输入备注信息" />
              </el-form-item>
            </el-col>
          </el-row> -->
          </el-form>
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