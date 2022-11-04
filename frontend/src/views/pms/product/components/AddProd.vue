<template>
  <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
    <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
      <el-row>
        <el-col>
          <el-form-item label="产品名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入产品名称" clearable />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="产品编号" prop="number">
            <el-input v-model="form.number" placeholder="请输入产品编号" clearable />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="产品类型" prop="type">
            <y-select v-model="form.type" placeholder="请选择产品类型" :options="pms_product_type" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="负责人" prop="owner">
            <y-select v-model="form.owner" placeholder="请选择负责人" :options="
              props.operType === 'update'
                ? proxy.initOptions(form.owner, form.owner_name)
                : []
            " :getOptions="listUser" type="api" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="状态" prop="status">
            <y-radio v-model="form.status" :options="sys_normal_disable" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="产品描述" prop="desc">
            <el-input v-model="form.desc" placeholder="请输入产品名称" type="textarea" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="备注" prop="remark">
            <el-input v-model="form.remark" placeholder="请输入备注信息" type="textarea" />
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="AddProd">
import { listUser } from "@/api/system/user";

const { proxy } = getCurrentInstance();
const { pms_product_type, sys_normal_disable } = proxy.useDict("pms_product_type", "sys_normal_disable");


const data = reactive({
  form: {},
  queryParams: {
    nopaginate: true,
    product: undefined,
    version: undefined,
    module: undefined,
    name: undefined,
  },
  rules: {
    number: [
      { required: true, message: "产品编号不能为空", trigger: "blur" },
    ],
    name: [{ required: true, message: "产品名称不能为空", trigger: "blur" }],
    type: [{ required: true, message: "产品类型不能为空", trigger: "blur" }],
  }
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
  id: { type: Number, default: null },
  open: { type: Boolean, default: false },
  title: { type: String, default: "" },
  operType: { type: String, default: "add" },
  getMethod: { type: Function, default: undefined },
  addMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
})

/** 打开对话框事件 */
function beforeOpen() {
  switch (props.operType) {
    case "update":
      props.getMethod(props.id).then((res) => {
        form.value = res.data;
        queryParams.product = form.product;
        queryParams.version = form.version;
        queryParams.module = form.model;
      });
    default:
      form.value = {
        status: "0",
      };
      proxy.resetForm("addRef");
  }
}

function afterSumbit() {
  proxy.$emit("afterSumbit");
}

function beforeClose() {
  proxy.$emit("beforeClose");
}

/** 提交按钮事件 */
function submit() {
  proxy.$refs['addRef'].validate((valid) => {
    if (valid) {
      if (form.value.id != undefined) {
        props.updateMethod(form.value).then((res) => {
          proxy.$modal.msgSuccess("修改成功");
          afterSumbit();
        });
      } else {
        props.addMethod(form.value).then((res) => {
          proxy.$modal.msgSuccess("新增成功");
          afterSumbit();
        });
      }
    }
  });
}

/** 关闭按钮事件 */
function cancel() {
  beforeClose();
}
</script>
