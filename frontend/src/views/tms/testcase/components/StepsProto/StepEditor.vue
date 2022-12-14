<template>
  <y-dialog @open="open" @close='emit("close")' width="800px" :close-on-click-modal="false"
    :close-on-press-escape="false" append-to-body>
    <el-form ref="auRef" :model="form" :rules="rules" size="default" label-width="120px">
      <el-row>
        <el-col>
          <el-form-item label="步骤描述" prop="step">
            <el-input v-model="form.step" placeholder="请输入步骤描述" clearable />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row :gutter="20" justify="space-between">
        <el-col :span="10">
          <el-form-item label="协议名称" prop="proto">
            <y-select valueKey="name" v-model="form.proto" placeholder="请选择待测协议" :getOptions="listType"
              :params="protoParams" @change="changeProtocolOptions" />
          </el-form-item>
        </el-col>
        <el-col :span="10">
          <el-form-item label="字段名称" prop="field">
            <y-select valueKey="name" v-model="form.field" placeholder="请选择待测字段" :getOptions="listField"
              :params="fieldParams" />
          </el-form-item>
        </el-col>
        <el-col :span="4">
          <el-button plain type="primary" @click="handleProtoMgr">
            协议管理<el-icon class="el-icon--right">
              <Operation />
            </el-icon>
          </el-button>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="数据文件" prop="pcap">
            <el-input v-model="form.pcap" placeholder="请输入数据文件路径" clearable />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="规则文件" prop="rule">
            <el-input v-model="form.rule" placeholder="请输入规则文件路径" clearable />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="期望值" prop="exp">
            <el-input v-model="form.exp" placeholder="请输入期望值" clearable type="textarea" />
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确定</el-button>
      </div>
    </template>
  </y-dialog>
</template>
  
<script setup name="AuStep">
import { listType } from "@/api/stms/protocol/type";
import { listField } from "@/api/stms/protocol/field";

const { proxy } = getCurrentInstance();
const { } = proxy.useDict();

const emit = defineEmits(['close'])

const data = reactive({
  form: {},
  protoParams: {
    product: props.product
  },
  fieldParams: {
    proto_name: undefined,
  },
  rules: {
    step: [
      { required: true, message: "步骤描述不能为空", trigger: "blur" },
    ],
    proto: [
      { required: true, message: "协议名称不能为空", trigger: "blur" },
    ],
    field: [{ required: true, message: "字段名称不能为空", trigger: "blur" }],
    pcap: [{ required: true, message: "数据文件不能为空", trigger: "blur" }],
    exp: [
      { required: true, message: "预期值不能为空", trigger: "blur" },
    ],
  }
});

const { protoParams, fieldParams, form, rules } = toRefs(data);

const props = defineProps({
  product: '',
  step: {},
})

/** 获取选中的产品对象信息 */
function changeProtocolOptions(val) {
  fieldParams.value.proto_name = val;
  form.value.field = undefined;
}

/** 打开对话框事件 */
function open() {
  form.value = props.step
};

/** 提交按钮事件 */
function submit() {
  proxy.$refs['auRef'].validate((valid) => {
    if (valid) {
      proxy.$modal.msgSuccess("修改成功");
      emit('close')
    }
  });
};

/** 跳转至协议管理界面 */
function handleProtoMgr() {
  const obj = { path: "/stms/protocol" };
  proxy.$tab.openPage(obj);
}
</script>