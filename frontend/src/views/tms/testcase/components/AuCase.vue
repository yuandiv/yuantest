<template>
  <y-dialog @open="open" @close='emit("close")' width="800px" append-to-body>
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
            <y-select v-model="form.product" placeholder="请选择所属产品" :options="
              props.operType === 'update'
                ? proxy.initOptions(form.product, form.product_name)
                : []
            " :getOptions="listProduct" @change="changeProductOptions" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="所属模块" prop="module">
            <y-select v-model="form.module" placeholder="请选择所属模块" :options="
              props.operType === 'update'
                ? proxy.initOptions(form.module, form.module_name)
                : []
            " :getOptions="listModule" @change="changeModuleOptions" />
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
            <el-table :data="form.steps" border style="width: 100%">
              <el-table-column prop="id" label="编号" width="60">
              </el-table-column>
              <el-table-column prop="step" label="步骤">
                <template #default="scope">
                  <el-input v-model="scope.row.step"></el-input>
                </template>
              </el-table-column>
              <el-table-column prop="exp" label="预期">
                <template #default="scope">
                  <el-input v-model="scope.row.exp"></el-input>
                </template>
              </el-table-column>
              <el-table-column label="操作" align="center" width="110" class-name="small-padding fixed-width">
                <template #default="scope">
                  <el-tooltip content="添加" placement="top">
                    <el-button link type="primary" icon="Plus" @click="handleAddStep(scope.row)"></el-button>
                  </el-tooltip>
                  <el-tooltip content="删除" placement="top">
                    <el-button link type="primary" icon="Minus" @click="handleDelStep(scope.row)">
                    </el-button>
                  </el-tooltip>
                </template>
              </el-table-column>
            </el-table>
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
            <y-select v-model="form.reqs" placeholder="请选择关联需求" :options="
              props.operType === 'update'
                ? proxy.initOptions(form.reqs, form.reqs_name)
                : []
            " :getOptions="listRequirement" multiple />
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

<script setup name="AuCase">
import { listProduct } from "@/api/pms/product";
import { listModule } from "@/api/pms/module";
import { listRequirement } from "@/api/pms/requirement";

const { proxy } = getCurrentInstance();
const { sys_yes_no, sys_priority_level, sys_normal_disable, tms_tc_type, tms_tc_stage, } = proxy.useDict("sys_yes_no", "sys_priority_level", "sys_normal_disable", "tms_tc_type", "tms_tc_stage");

const emit = defineEmits(['submited', 'close'])

const data = reactive({
  form: {},
  queryParams: {
    nopaginate: true,
    product: undefined,
    module: undefined,
    name: undefined,
  },
  rules: {
    number: [
      { required: true, message: "用例编号不能为空", trigger: "blur" },
    ],
    name: [{ required: true, message: "用例名称不能为空", trigger: "blur" }],
    product: [
      { required: true, message: "产品名称不能为空", trigger: "blur" },
    ],
    module: [
      { required: true, message: "模块名称不能为空", trigger: "blur" },
    ],
    type: [{ required: true, message: "用例类型不能为空", trigger: "blur" }],
    level: [{ required: true, message: "用例级别不能为空", trigger: "blur" }],
    stage: [{ required: true, message: "适用阶段不能为空", trigger: "blur" }],
    isauto: [
      { required: true, message: "是否可自动化不能为空", trigger: "blur" },
    ],
    status: [
      { required: true, message: "需求状态不能为空", trigger: "blur" },
    ],
    steps: [{ required: true, message: "用例描述不能为空", trigger: "blur" }],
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
  form.value.module = undefined;
  form.value.parent = undefined;
}

/** 获取选中的模块对象信息 */
function changeModuleOptions(val) {
  queryParams.value.module = val;
  form.value.parent = undefined;
}


/** 打开对话框事件 */
function open() {
  switch (props.operType) {
    case "update":
      props.getMethod(props.id).then((res) => {
        form.value = res.data;
        form.value.params = JSON.stringify(form.value.params) == '{}' ? undefined : form.value.params
        queryParams.value.product = form.value.product;
        queryParams.value.module = form.value.model;
      });
    default:
      reset()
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

/** 添加测试用例步骤 */
function handleAddStep(row) {
  const step = {
    id: row.id + 1,
    step: '',
    exp: '',
  }
  form.value.steps.splice(row.id, 0, step)
  form.value.steps.map(comfortList)
}

/** 删除测试用例步骤 */
function handleDelStep(row) {
  if (row.id > 1) {
    form.value.steps.splice(row.id - 1, 1)
    form.value.steps.map(comfortList)
  }
}

/** 序列化列表中Id字段 */
function comfortList(v, i, a) {
  v.id = i + 1
}
</script>