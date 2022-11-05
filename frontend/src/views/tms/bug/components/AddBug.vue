<template>
  <y-dialog
    v-model="open"
    :title="title"
    @open="beforeOpen"
    :before-close="beforeClose"
    width="800px"
    append-to-body
  >
    <el-form
      ref="addRef"
      :model="form"
      :rules="rules"
      size="default"
      label-width="120px"
    >
      <el-row>
        <el-col>
          <el-form-item label="缺陷名称" prop="name">
            <el-input
              v-model="form.name"
              placeholder="请输入缺陷名称"
              clearable
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="所属产品" prop="product">
            <y-select
              v-model="form.product"
              placeholder="请选择所属产品"
              :options="
                props.operType === 'update'
                  ? proxy.initOptions(form.product, form.product_name)
                  : []
              "
              :getOptions="listProduct"
              type="api"
              @change="changeProductOptions"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="所属模块" prop="module">
            <y-select
              v-model="form.module"
              placeholder="请选择所属模块"
              :options="
                props.operType === 'update'
                  ? proxy.initOptions(form.module, form.module_name)
                  : []
              "
              :getOptions="listModule"
              type="api"
              @change="changeModuleOptions"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="影响版本" prop="impactVer">
            <y-select
              v-model="form.impactVer"
              placeholder="请选择影响版本"
              :options="
                props.operType === 'update'
                  ? proxy.initOptions(form.impactVer, form.impactVer_name)
                  : []
              "
              :getOptions="listVersion"
              type="api"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="缺陷类型" prop="type">
            <y-select
              v-model="form.type"
              placeholder="请选择缺陷类型"
              :options="tms_bug_type"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="严重性" prop="gravity">
            <y-select
              v-model="form.gravity"
              placeholder="请选择严重性"
              :options="sys_gravity_level"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="优先级" prop="priority">
            <y-select
              v-model="form.priority"
              placeholder="请选择优先级"
              :options="sys_priority_level"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="测试负责人" prop="cowner">
            <y-select
              v-model="form.cowner"
              placeholder="请选择测试负责人"
              :options="
                props.operType === 'update'
                  ? proxy.initOptions(form.cowner, form.cowner_name)
                  : []
              "
              :getOptions="listUser"
              type="api"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="开发负责人" prop="downer">
            <y-select
              v-model="form.downer"
              placeholder="请选择开发负责人"
              :options="
                props.operType === 'update'
                  ? proxy.initOptions(form.downer, form.downer_name)
                  : []
              "
              :getOptions="listUser"
              type="api"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="期望解决时间" prop="expClosedTime">
            <el-date-picker
              v-model="form.expClosedTime"
              type="datetime"
              placeholder="请选择期望解决时间"
              style="width: 100%"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="是否线上缺陷" prop="isOnline">
            <y-radio v-model="form.isOnline" :options="sys_yes_no" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="关联用例" prop="tcs">
            <y-select
              v-model="form.tcs"
              placeholder="请选择所属模块"
              :options="
                props.operType === 'update'
                  ? proxy.initOptions(form.tcs, form.tcs_name)
                  : []
              "
              :getOptions="listTestCase"
              type="api"
              multiple
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="缺陷描述" prop="desc">
            <el-input
              v-model="form.desc"
              placeholder="请输入缺陷描述"
              type="textarea"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col>
          <el-form-item label="备注" prop="remark">
            <el-input
              v-model="form.remark"
              placeholder="请输入备注信息"
              type="textarea"
            />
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

<script setup name="AddBug">
import { listProduct } from "@/api/pms/product";
import { listVersion } from "@/api/pms/version";
import { listModule } from "@/api/pms/module";
import { listTestCase } from "@/api/tms/testcase";
import { listUser } from "@/api/system/user";

const { proxy } = getCurrentInstance();
const { tms_bug_type, sys_gravity_level, sys_priority_level, sys_yes_no } =
  proxy.useDict(
    "tms_bug_type",
    "sys_gravity_level",
    "sys_priority_level",
    "sys_yes_no"
  );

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
    name: [{ required: true, message: "需求名称不能为空", trigger: "blur" }],
    product: [{ required: true, message: "产品名称不能为空", trigger: "blur" }],
    version: [{ required: true, message: "版本名称不能为空", trigger: "blur" }],
    module: [{ required: true, message: "模块名称不能为空", trigger: "blur" }],
    impactVer: [
      { required: true, message: "影响版本名称不能为空", trigger: "blur" },
    ],
    type: [{ required: true, message: "缺陷类型不能为空", trigger: "blur" }],
    gravity: [{ required: true, message: "严重性不能为空", trigger: "blur" }],
    priority: [{ required: true, message: "优先级不能为空", trigger: "blur" }],
    expClosedTime: [
      { required: true, message: "期望解决时间不能为空", trigger: "blur" },
    ],
    cowner: [
      { required: true, message: "测试负责人不能为空", trigger: "blur" },
    ],
    downer: [
      { required: true, message: "开发负责人不能为空", trigger: "blur" },
    ],
    tcs: [{ required: true, message: "关联用例不能为空", trigger: "blur" }],
    isOnline: [
      { required: true, message: "是否线上缺陷不能为空", trigger: "blur" },
    ],
    desc: [{ required: true, message: "缺陷描述不能为空", trigger: "blur" }],
  },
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
});

/** 获取选中的产品对象信息 */
function changeProductOptions(val) {
  queryParams.product = val;
  form.version = undefined;
  form.module = undefined;
  form.parent = undefined;
}

/** 获取选中的模块对象信息 */
function changeModuleOptions(val) {
  queryParams.module = val;
  form.parent = undefined;
}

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
        isOnline: "N",
        status: "0",
        priority: "0",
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
  proxy.$refs["addRef"].validate((valid) => {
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
