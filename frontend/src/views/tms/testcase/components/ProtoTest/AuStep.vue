<template>
  <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
    <el-form ref="auRef" :model="form" :rules="rules" size="default" label-width="120px">
      <el-row>
        <el-col>
          <el-form-item label="步骤描述" prop="step">
            <el-input v-model="form.step" placeholder="请输入步骤描述" clearable />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="协议名称" prop="proto">
            <y-select v-model="form.proto" placeholder="请选择待测协议" :options="
              props.operType === 'update'
                ? proxy.initOptions(form.proto, form.protocol_name)
                : []
            " :getOptions="listType" @change="changeProtocolOptions" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="字段名称" prop="field">
            <y-select v-model="form.field" placeholder="请选择待测字段" :options="
              props.operType === 'update'
                ? proxy.initOptions(form.field, form.field_name)
                : []
            " :getOptions="listField" />
          </el-form-item>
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
        <el-button type="warning" @click="reset">重置</el-button>
        <el-button @click='emit("close")'>取消</el-button>
      </div>
    </template>
  </y-dialog>
</template>
  
<script setup name="AuStep">
import { listType } from "@/api/stms/protocol/type";
import { listField } from "@/api/stms/protocol/field";

const { proxy } = getCurrentInstance();
const { } = proxy.useDict();

const emit = defineEmits(['submited', 'close'])

const data = reactive({
  form: {},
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

const { form, rules } = toRefs(data);

const props = defineProps({
  step: {}
})

/** 获取选中的产品对象信息 */
function changeProtocolOptions(val) {
  form.value.field = undefined;
}

/** 打开对话框事件 */
function open() {
  form.value = props.step
}

/** 重置Form方法 */
function reset() {
  form.value = {
  };
  proxy.resetForm("auRef");
}

/** 提交按钮事件 */
function submit() {
  proxy.$refs['auRef'].validate((valid) => {
    if (valid) {
      form.value.id = props.step.id
      proxy.$modal.msgSuccess("添加成功");
      submited()
    }
  });
}

/** submited事件 */
function submited() {
  emit('submited', form.value)
  emit('close')
}
</script>