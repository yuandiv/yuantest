<template>
  <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
    <el-form ref="auRef" :model="form" :rules="rules" size="default" label-width="120px">
      <el-row>
        <el-col>
          <el-form-item label="用例名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入用例名称" clearable />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="用例编号" prop="number">
            <el-input v-model="form.number" placeholder="请输入用例编号" clearable />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="所属产品" prop="product">
            <y-select v-model="form.product" placeholder="请选择所属产品" :getOptions="listProduct"
              @change="changeProductOptions" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="所属模块" prop="module">
            <y-select v-model="form.module" placeholder="请选择所属模块" :getOptions="listModule" :params="queryParams" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="用例类型" prop="type">
            <y-select v-model="form.type" placeholder="请选择用例类型" :options="tms_tc_type" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="用例级别" prop="level">
            <y-select v-model="form.level" placeholder="请选择用例级别" :options="sys_priority_level" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="适用阶段" prop="stage">
            <y-select v-model="form.stage" placeholder="请选择适用阶段" :options="tms_tc_stage" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row v-if="['8', '10'].includes(form.type)">
        <el-col :span="12">
          <el-form-item label="协议名称" prop="protocol">
            <y-select v-model="form.protocol" placeholder="请选择协议名称" :getOptions="listProtocolType" :params="queryParams"
              @change="changeProtocolTypeOptions" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="协议字段" prop="ptfield">
            <y-select v-model="form.ptfield" placeholder="请选择协议字段" :getOptions="listProtocolField"
              :params="queryParams" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row v-if="['11'].includes(form.type)">
        <el-col :span="12">
          <el-form-item label="报文名称" prop="packet">
            <y-select v-model="form.packet" placeholder="请选择报文名称" :getOptions="listPacketType" :params="queryParams"
              @change="changePacketTypeOptions" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="报文字段" prop="pkfield">
            <y-select v-model="form.pkfield" placeholder="请选择报文字段" :getOptions="listPacketField" :params="queryParams" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row v-if="['8', '9', '10', '11'].includes(form.type)">
        <el-col>
          <el-form-item label="样本数据" prop="pcap">
            <el-input v-model="form.pcap" placeholder="请输入样本数据" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row v-if="['9', '10', '11'].includes(form.type)">
        <el-col>
          <el-form-item label="样本规则" prop="rule">
            <el-input v-model="form.rule" placeholder="请输入样本规则" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row v-if="['8', '9', '10', '11'].includes(form.type)">
        <el-col>
          <el-form-item label="期望值" prop="expect">
            <el-input v-model="form.expect" type="textarea" placeholder="请输入期望值" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="状态" prop="status">
            <y-radio v-model="form.status" :options="sys_normal_disable" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="是否可自动化" prop="isauto">
            <y-radio v-model="form.isauto" :options="sys_yes_no" />
          </el-form-item>
        </el-col>
      </el-row>
      <div v-if="!(['8', '9', '10', '11'].includes(form.type))">
        <el-row>
          <el-col>
            <el-form-item label="预置条件" prop="precondition">
              <el-input v-model="form.precondition" placeholder="请输入预置条件" type="textarea" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col>
            <el-form-item label="操作步骤" prop="steps" style="font-weight:bold">
              <steps :type="form.type" :module='form.module' :steps="form.steps" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col>
            <el-form-item label="自动化参数" prop="params">
              <el-input v-model="form.params" placeholder="请输入自动化参数" type="textarea" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col>
            <el-form-item label="关联需求" prop="reqs">
              <y-select v-model="form.reqs" placeholder="请选择关联需求" :getOptions="listRequirement" :params=queryParams
                multiple />
            </el-form-item>
          </el-col>
        </el-row>
      </div>
      <el-row>
        <el-col>
          <el-form-item label="描述信息" prop="desc">
            <el-input v-model="form.desc" type="textarea" placeholder="请输入描述信息" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="备注" prop="remark">
            <editor v-model="form.remark" placeholder="请输入备注信息" />
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确定</el-button>
        <el-button type="warning" @click="reset">重置</el-button>
        <el-button @click='emit("close")'>取消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="AuCase">

import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";
import { listRequirement } from "@/api/pms/requirement";
import { listProtocolType } from "@/api/sms/protocol/type";
import { listProtocolField } from "@/api/sms/protocol/field";
import { listPacketType } from "@/api/sms/packet/type";
import { listPacketField } from "@/api/sms/packet/field";
import Steps from './Steps'

const { proxy } = getCurrentInstance();
const { sys_yes_no, sys_priority_level, sys_normal_disable, tms_tc_type, tms_tc_stage, } = proxy.useDict("sys_yes_no", "sys_priority_level", "sys_normal_disable", "tms_tc_type", "tms_tc_stage");

const emit = defineEmits(['submited', 'close'])

const data = reactive({
  form: {},
  queryParams: {
    product: undefined,
    protocol: undefined,
    packet: undefined,
    name: undefined,
    type: undefined,
    status: undefined,
  },
  rules: {
    number: [
      { required: true, message: "用例编号不能为空", trigger: "blur" },
    ],
    name: [{ required: true, message: "用例名称不能为空", trigger: "blur" }],
    product: [
      { required: true, message: "所属产品不能为空", trigger: "blur" },
    ],
    module: [
      { required: true, message: "所属模块不能为空", trigger: "blur" },
    ],
    type: [{ required: true, message: "用例类型不能为空", trigger: "blur" }],
    level: [{ required: true, message: "用例级别不能为空", trigger: "blur" }],
    stage: [{ required: true, message: "适用阶段不能为空", trigger: "blur" }],
    protocol: [{ required: true, message: "协议名称不能为空", trigger: "blur" }],
    ptfield: [{ required: true, message: "协议字段不能为空", trigger: "blur" }],
    packet: [{ required: true, message: "报文名称不能为空", trigger: "blur" }],
    pkfield: [{ required: true, message: "报文字段不能为空", trigger: "blur" }],
    pcap: [{ required: true, message: "样本数据不能为空", trigger: "blur" }],
    rule: [{ required: true, message: "样本规则不能为空", trigger: "blur" }],
    expect: [{ required: true, message: "预期值不能为空", trigger: "blur" }],
    isauto: [
      { required: true, message: "是否可自动化不能为空", trigger: "blur" },
    ],
    status: [
      { required: true, message: "需求状态不能为空", trigger: "blur" },
    ],
    steps: [{ required: true, message: "用例描述不能为空", trigger: "blur" }],
    reqs: [{ required: true, message: "关联需求不能为空", trigger: "blur" }],
  }
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
  id: { type: String, default: "" },
  operate: { type: String, default: "add" },
  getMethod: { type: Function, default: undefined },
  addMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
})

/** 切换产品对象事件 */
function changeProductOptions(val) {
  queryParams.value.product = val;
  form.value.module = undefined;
  form.value.reqs = undefined;
}

/** 切换协议对象事件 */
function changeProtocolTypeOptions(val) {
  queryParams.value.protocol = val;
  form.value.field = undefined;
}

/** 切换报文对象事件 */
function changePacketTypeOptions(val) {
  queryParams.value.packet = val;
  form.value.pkfield = undefined;
}

/** 打开对话框事件 */
function open() {
  switch (props.operate) {
    case "update":
      props.getMethod(props.id).then((res) => {
        form.value = res.data;
        console.log(form.value)
        form.value.params = JSON.stringify(form.value.params) == '{}' ? undefined : form.value.params
        queryParams.value.product = form.value.product;
        queryParams.value.protocol = form.value.protocol;
        queryParams.value.packet = form.value.packet;
      });
      break;
    default:
      reset()
      break;
  }
}

/** 重置Form方法 */
function reset() {
  form.value = {
    type: "0",
    level: "0",
    stage: "2",
    isauto: "Y",
    status: "0",
    params: '{}',
    steps: [{
      id: 1,
      step: '',
      exp: '',
    }]
  };
  proxy.resetForm("auRef");
}

/** 提交按钮事件 */
function submit() {
  proxy.$refs['auRef'].validate((valid) => {
    if (valid) {
      if (form.value.id != undefined) {
        props.updateMethod(form.value).then((res) => {
          proxy.$modal.msgSuccess("修改成功");
          submited()
        });
      } else {
        props.addMethod(form.value).then((res) => {
          proxy.$modal.msgSuccess("新增成功");
          submited()
        });
      }
    }
  });
}

/** submited事件 */
function submited() {
  emit('submited')
  emit('close')
}
</script>