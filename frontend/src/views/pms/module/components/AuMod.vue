<template>
  <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
    <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
      <el-row>
        <el-col>
          <el-form-item label="模块名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入模块名称" clearable />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="所属产品" prop="product">
            <y-select v-model="form.product" placeholder="请选择所属产品" :options="
              props.operType === 'update'
                ? proxy.initOptions(form.product, form.product_name)
                : []
            " :getOptions="listProduct" @change="changeProductOptions" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="父模块" prop="parent">
            <y-select v-model="form.parent" placeholder="请选择父模块" :options="
              props.operType === 'update'
                ? proxy.initOptions(form.parent, form.parent_name)
                : []
            " :getOptions="listModule" :params="queryParams" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="负责人" prop="owner">
            <y-select v-model="form.owner" placeholder="请选择所负责人" :options="
              props.operType === 'update'
                ? proxy.initOptions(form.owner, form.owner_name)
                : []
            " :getOptions="listUser" />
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
          <el-form-item label="模块描述" prop="desc">
            <el-input v-model="form.desc" placeholder="请输入模块描述" type="textarea" />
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
        <el-button type="primary" @click="submit">确定</el-button>
        <el-button type="warning" @click="reset">重置</el-button>
        <el-button @click='emit("close")'>取消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="AuMod">
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";
import { listUser } from "@/api/system/user";

const { proxy } = getCurrentInstance();
const { sys_normal_disable } = proxy.useDict("sys_normal_disable");

const emit = defineEmits(['submited', 'close'])

const data = reactive({
  form: {},
  queryParams: {
    nopaginate: true,
    product: undefined,
  },
  rules: {
    product: [
      { required: true, message: "产品名称不能为空", trigger: "blur" },
    ],
    name: [{ required: true, message: "模块名称不能为空", trigger: "blur" }],
  }
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
  id: { type: String, default: "" },
  operType: { type: String, default: "add" },
  getMethod: { type: Function, default: undefined },
  addMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
})

/** 获取选中的产品对象信息 */
function changeProductOptions(val) {
  queryParams.value.product = val;
  form.value.parent = undefined;
}

/** 打开对话框事件 */
function open() {
  switch (props.operType) {
    case "update":
      props.getMethod(props.id).then((res) => {
        form.value = res.data;
        queryParams.value.product = form.value.product;
      });
    default:
      reset()
  }
}

/** 重置Form方法 */
function reset() {
  form.value = {
    status: "0",
  };
  proxy.resetForm("addRef");
}

/** 提交按钮事件 */
function submit() {
  proxy.$refs['addRef'].validate((valid) => {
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
