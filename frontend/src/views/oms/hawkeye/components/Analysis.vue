<template>
  <y-dialog @close="emit('close')" width="1000px" append-to-body>
    <el-form ref="addRef" :model="form" size="default" label-width="120px">
      <el-row>
        <el-form-item label="分析结论" prop="analysis">
          <y-select
            v-model="form.analysis"
            placeholder="请选择分析结论"
            :options="tms_tc_analysis"
          />
        </el-form-item>
      </el-row>
      <el-row>
        <el-form-item label="备注" prop="remark">
          <el-input
            v-model="form.remark"
            type="textarea"
            :rows="5"
            placeholder="请输入备注信息"
          />
        </el-form-item>
      </el-row>
      <el-row>
        <el-form-item label="标签" prop="tags">
          <y-tag v-model="form.tags" :closable="true" />
        </el-form-item>
      </el-row>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确定</el-button>
        <el-button @click="emit('close')">取消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="Analysis">
import useUserStore from "@/store/modules/user";
import { reactive } from "vue";
const { proxy } = getCurrentInstance();

const emit = defineEmits(["submited", "close"]);

const { tms_job_status, tms_tc_analysis, tms_tc_result } = proxy.useDict(
  "tms_job_status",
  "tms_tc_analysis",
  "tms_tc_result"
);

const data = reactive({
  form: {},
  rules: {},
});

const { form, rules } = toRefs(data);

const props = defineProps({
  data: { type: Array, default: undefined },
  updateJobLog: { type: Function, default: undefined },
});

/** 提交按钮事件 */
function submit() {
  try {
    useUserStore()
      .getInfo()
      .then((res) => {
        props.data.forEach((val) => {
          val.status = "1";
          val.tags = form.value.tags;
          val.remark = form.value.remark;
          val.analyser = res.data.user.id;
          val.analysis = form.value.analysis;

          props.updateJobLog(val).then(() => {
            proxy.$modal.msgSuccess("操作成功");
            submited();
          });
        });
      });
  } catch (err) {
    proxy.$modal.msgError(`操作失败，失败原因请参考：${err}`);
  }
}

/** submited事件 */
function submited() {
  emit("submited");
  emit("close");
}
</script>
