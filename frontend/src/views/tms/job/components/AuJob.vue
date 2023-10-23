<template>
  <y-dialog @open="open" @close="emit('close')" width="1000px" append-to-body>
    <el-form ref="addRef" :model="form" :rules="rules" size="default" label-width="120px">
      <el-row>
        <el-col :span="24">
          <el-form-item label="任务名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入任务名称" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="所属产品" prop="product">
            <y-select v-model="form.product" placeholder="请选择所属产品" :getOptions="listProduct"
              @change="changeProductOptions" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="负责人" prop="owner">
            <y-select v-model="form.owner" placeholder="请选择负责人" :getOptions="listUser" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="任务类型" prop="type">
            <y-select v-model="form.type" placeholder="请选择任务类型" :options="tms_job_type" @change="handleTypeChange" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="测试场景" prop="scene">
            <y-select v-model="form.scene" placeholder="请选择测试场景" :options="tms_job_scene" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="选择用例" style="font-weight:bold">
            <el-checkbox v-model="caseExpand" @change="handleCheckedTreeExpand($event)">展开/折叠
            </el-checkbox>
            <el-checkbox v-model="caseNodeAll" @change="handleCheckedTreeNodeAll($event)">全选/全不选
            </el-checkbox>
            <el-checkbox v-model="caseCheckStrictly" @change="handleCheckedTreeConnect($event)">父子联动
            </el-checkbox>
            <el-tree class="tree-border" :data="caseOptions" show-checkbox ref="caseRef" node-key="id"
              :check-strictly="!caseCheckStrictly" empty-text="加载中，请稍候" :props="{ label: 'name', children: 'children' }">
            </el-tree>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row v-if="automate">
        <el-col :span="24">
          <el-form-item prop="prescript">
            <template #label>
              <span>
                前置脚本
                <el-tooltip placement="top">
                  <template #content>
                    <div>
                      调用示例：print("Hello World")
                      <br />参数说明：Python字符串或 code 对象
                    </div>
                  </template>
                  <el-icon>
                    <question-filled />
                  </el-icon>
                </el-tooltip>
              </span>
            </template>
            <el-input v-model="form.prescript" :rows="5" type="textarea" placeholder="请输入脚本内容" />
          </el-form-item>
        </el-col>
        <el-col :span="24">
          <el-form-item prop="params">
            <template #label>
              <span>
                任务参数
                <el-tooltip placement="top">
                  <template #content>
                    <div>
                      调用示例：{"username":"admin"}
                      <br />参数说明：参数请采用JSON格式
                    </div>
                  </template>
                  <el-icon>
                    <question-filled />
                  </el-icon>
                </el-tooltip>
              </span>
            </template>
            <el-input v-model="form.params" :rows="5" type="textarea" placeholder="请输入参数信息" />
          </el-form-item>
        </el-col>
        <el-col :span="24">
          <el-form-item prop="postscript">
            <template #label>
              <span>
                后置脚本
                <el-tooltip placement="top">
                  <template #content>
                    <div>
                      调用示例：print("Hello World")
                      <br />参数说明：Python字符串或 code 对象
                    </div>
                  </template>
                  <el-icon>
                    <question-filled />
                  </el-icon>
                </el-tooltip>
              </span>
            </template>
            <el-input v-model="form.postscript" :rows="5" type="textarea" placeholder="请输入脚本内容" />
          </el-form-item>
        </el-col>
        <el-col :span="24">
          <el-form-item label="Cron表达式" prop="cron">
            <el-input v-model="form.cron" placeholder="请输入cron执行表达式">
              <template #append>
                <el-button type="primary" @click="handleShowCron">
                  生成表达式
                  <i class="el-icon-time el-icon--right"></i>
                </el-button>
              </template>
            </el-input>
          </el-form-item>
        </el-col>
      </el-row>
      <el-form-item label="备注" prop="remark">
        <editor v-model="form.remark" placeholder="请输入备注信息" />
      </el-form-item>
    </el-form>
    <y-dialog title="Cron表达式生成器" v-model="openCron" append-to-body destroy-on-close>
      <crontab @submit="submitCronTab" @close="openCron = false" :expression="expression">
      </crontab>
    </y-dialog>

    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确定</el-button>
        <el-button type="warning" @click="reset">重置</el-button>
        <el-button @click="emit('close')">取消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script setup name="AuJob">
import { listProduct } from "@/api/pms/product";
import { listUser } from "@/api/sys/user";
import { treeselect } from "@/api/pms/module";
import Crontab from "@/components/Crontab";

const { proxy } = getCurrentInstance();
const { tms_job_scene, tms_job_type } = proxy.useDict(
  "tms_job_scene",
  "tms_job_type"
);

const emit = defineEmits(["submited", "close"]);

const automate = ref(false);
const openCron = ref(false);
const expression = ref("");
const caseOptions = ref([]);
const caseRef = ref(null);
const caseExpand = ref(true);
const caseNodeAll = ref(false);
const caseCheckStrictly = ref(true);
const defaultParams = ref(
  {
    "dut": {
      "host": "",
      "username": "",
      "password": "",
    },
    "setting": {
      "accurate": [],
      "search_mode": "many",
      "duplicate_check": false
    },
    "scripts": {
      "online": false,
      "update_rule_script": "/var/yuantest/scripts/update_rule_script.py",
      "send_data_script": "/var/yuantest/scripts/send_data_script.py",
      "count_hits_packets_script": "/var/yuantest/scripts/count_hits_packets_script.py",
    },
    "resources": {
      "resource": "",
      "deep_resource": "",
      "proto_lowercase": false,
      "proto_uppercase": false,
      "pcap_lowercase": false,
      "pcap_uppercase": false,
      "datetime_format": true
    },
    "compare": {
      "compare_mode": "==",
      "ignore_order": true,
      "ignore_string_case": true,
      "report_repetition": true
    }
  }
)

const data = reactive({
  form: {},
  queryParams: {
    name: undefined,
    scene: undefined,
    product: undefined,
    protocol: undefined,
    showcase: true,
    status: undefined,
    page: 1,
    limit: 10,
  },
  rules: {
    name: [{ required: true, message: "任务名称不能为空", trigger: "blur" }],
    type: [{ required: true, message: "任务类型不能为空", trigger: "blur" }],
    scene: [{ required: true, message: "测试场景不能为空", trigger: "blur" }],
    product: [{ required: true, message: "所属产品不能为空", trigger: "blur" }],
    tcs: [{ required: true, message: "执行用例不能为空", trigger: "blur" }],
    owner: [{ required: true, message: "负责人不能为空", trigger: "blur" }],
  }
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
  id: { type: String, default: "" },
  operate: { type: String, default: "add" },
  getMethod: { type: Function, default: undefined },
  addMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 切换手动/自动化任务/自动化专项任务类型 */
function handleTypeChange(val) {
  automate.value = val === "1" ? true : false;
}

/** 获取选中的产品对象信息 */
function changeProductOptions(val) {
  queryParams.value.product = val;
  treeselect(queryParams.value).then((response) => {
    caseOptions.value = response.data;
  });
}

/** cron表达式按钮操作 */
function handleShowCron() {
  expression.value = form.value.cron;
  openCron.value = true;
}

/** 确定后回传值 */
function submitCronTab(value) {
  form.value.cron = value;
}

function getTreeNodes(treeNodes, checkedKeys) {
  treeNodes(queryParams.value).then((response) => {
    caseOptions.value = response.data;
    checkedKeys.forEach((v) => {
      nextTick(() => {
        caseRef.value.setChecked(v.value, true, true);
      });
    });
  });
}

/** 打开对话框事件 */
function open() {
  switch (props.operate) {
    case "update":
      props.getMethod(props.id).then((res) => {
        form.value = res.data;
        nextTick(() => {
          handleTypeChange(form.value.type)
          queryParams.value.product = form.value.product.value
          getTreeNodes(treeselect, form.value.tcs)
        });
      });
    default:
      reset();
  }
}

/** 重置Form方法 */
function reset() {
  handleTypeChange();
  handleCheckedTreeNodeAll();
  caseExpand.value = false;
  caseNodeAll.value = false;
  form.value = {
    type: "0",
    status: "0",
    scene: "0",
    tcs: [],
    params: JSON.stringify(defaultParams.value)
  };
  proxy.resetForm("addRef");
}

/** 树权限（展开/折叠）*/
function handleCheckedTreeExpand(value) {
  let treeList = caseOptions.value;
  for (let i = 0; i < treeList.length; i++) {
    caseRef.value.store.nodesMap[treeList[i].id].expanded = value;
  }
}

/** 树权限（全选/全不选） */
function handleCheckedTreeNodeAll(value) {
  caseRef.value.setCheckedNodes(value ? caseOptions.value : []);
}

/** 树权限（父子联动） */
function handleCheckedTreeConnect(value) {
  caseCheckStrictly.value != true;
}

/** 所有用例节点数据 */
function getCaseAllCheckedKeys() {
  // 目前被选中的用例节点
  let checkedKeys = []
  let checkedNodes = caseRef.value.getCheckedNodes();

  checkedNodes.forEach(function (node) {
    if (node.type == "TestCase") {
      checkedKeys.push(node.id)
    }
  })

  // 半选中的用例节点
  let halfCheckedKeys = []
  let halfCheckedNodes = caseRef.value.getHalfCheckedNodes();
  halfCheckedNodes.forEach(function (node) {
    if (node.type == "TestCase") {
      halfCheckedKeys.push(node.id)
    }
  })
  checkedKeys.unshift.apply(checkedKeys, halfCheckedKeys);
  return checkedKeys;
}

/** 提交按钮事件 */
function submit() {
  form.value.tcs = getCaseAllCheckedKeys();
  proxy.$refs.addRef.validate((valid) => {
    if (valid) {
      if (form.value.id != undefined) {
        props.updateMethod(form.value).then((res) => {
          proxy.$modal.msgSuccess("修改成功");
          submited();
        });
      } else {
        props.addMethod(form.value).then((res) => {
          proxy.$modal.msgSuccess("新增成功");
          submited();
        });
      }
    }
  });
}

/** submited事件 */
function submited() {
  emit("submited");
  emit("close");
}
</script>
