<template>
  <y-dialog @open="open" @close="emit('close')" width="1000px" append-to-body>
    <el-form
      ref="resolveBugRef"
      :model="form"
      :rules="rules"
      size="default"
      label-width="120px"
    >
      <el-row>
        <el-col :span="12">
          <el-form-item label="解决方案" prop="resolved_type">
            <y-select
              v-model="form.resolved_type"
              placeholder="请选择解决方案"
              :options="tms_bug_resolved_type"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="负责人" prop="owner">
            <y-select
              v-model="form.owner"
              placeholder="请选择负责人"
              :optionsFunc="listUser"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="解决版本" prop="resolved_version">
            <y-select
              v-model="form.resolved_version"
              placeholder="请选择解决版本"
              :optionsFunc="listVersion"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="解决时间" prop="resolved_time">
            <el-date-picker
              v-model="form.resolved_time"
              type="datetime"
              placeholder="请期望解决时间"
              style="width: 100%"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="描述" prop="resolved_description">
            <y-editor
              editorId="editorBugResolved"
              v-model="form.resolved_description"
              placeholder="请输入描述信息"
            />
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确定</el-button>
        <el-button type="warning" @click="reset">重置</el-button>
        <el-button @click="emit('close')">取消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="BugResolve">
const { proxy } = getCurrentInstance();
import { listUser } from "@/api/sys/user";
import { listVersion } from "@/api/pms/version";
const { tms_bug_resolved_type } = proxy.useDict("tms_bug_resolved_type");

const emit = defineEmits(["submited", "close"]);

const data = reactive({
  form: {},
  rules: {
    resolved_type: [
      { required: true, message: "缺陷解决方案不能为空", trigger: "blur" },
    ],
    owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
  },
});

const { form, rules } = toRefs(data);

const props = defineProps({
  id: { type: String, default: "" },
  getMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 打开对话框事件 */
function open() {
  props.getMethod(props.id).then((res) => {
    form.value = res.data;
  });
  reset();
}

/** 重置Form方法 */
function reset() {
  form.value.resolved_type = "0";
}

/** 提交按钮事件 */
function submit() {
  proxy.$refs["resolveBugRef"].validate((valid) => {
    if (valid) {
      form.value.status = "resolved"; // 将缺陷状态置为 “已解决”
      props.updateMethod(form.value).then((res) => {
        proxy.$modal.msgSuccess("关闭成功");
        submited();
      });
    }
  });
}

/** submited事件 */
function submited() {
  emit("submited");
  emit("close");
}
</script>
