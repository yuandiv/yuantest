<template>
  <y-dialog @open="open" @close="emit('close')" width="1000px" append-to-body>
    <el-form
      ref="addRef"
      :model="form"
      :rules="rules"
      size="default"
      label-width="120px"
    >
      <el-row>
        <el-col :span="24">
          <el-form-item label="任务名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入任务名称" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="任务类型" prop="type">
            <y-select
              v-model="form.type"
              placeholder="请选择任务类型"
              :options="tms_job_type"
              @change="handleTypeChange"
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
          <el-form-item label="所属产品" prop="product">
            <y-select
              v-model="form.product"
              placeholder="请选择所属产品"
              :optionsFunc="listProduct"
              @change="changeProductOptions"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="测试计划" prop="testplan">
            <y-select
              v-model="form.testplan"
              placeholder="请选择测试计划"
              :optionsFunc="listTestPlan"
              :optionsParams="queryParams"
              @change="changeTestPlanOptions"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="执行节点" prop="nodes">
            <y-select
              v-model="form.nodes"
              placeholder="请选择执行节点"
              :optionsFunc="listNode"
              multiple
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="测试环境" prop="env">
            <y-select
              v-model="form.env"
              placeholder="请选择测试环境"
              :optionsFunc="listEnv"
            />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="测试用例" prop="tcs" style="font-weight: bold">
            <el-checkbox
              v-model="caseExpand"
              @change="handleCheckedTreeExpand($event)"
              >展开/折叠
            </el-checkbox>
            <el-checkbox
              v-model="caseNodeAll"
              @change="handleCheckedTreeNodeAll($event)"
              >全选/全不选
            </el-checkbox>
            <el-checkbox
              v-model="caseCheckStrictly"
              @change="handleCheckedTreeConnect($event)"
              >父子联动
            </el-checkbox>
            <el-tree
              class="tree-border"
              :data="caseOptions"
              show-checkbox
              ref="caseRef"
              node-key="id"
              :check-strictly="!caseCheckStrictly"
              empty-text="加载中，请稍候"
              :props="{ label: 'name', children: 'children' }"
            >
            </el-tree>
          </el-form-item>
        </el-col>
      </el-row>
      <div v-if="automate">
        <el-row>
          <el-col :span="12">
            <el-form-item>
              <template #label>
                <span>
                  <el-tooltip
                    content="执行策略影响测试用例并发与顺序执行"
                    placement="top"
                  >
                    <el-icon>
                      <question-filled />
                    </el-icon>
                  </el-tooltip>
                  执行策略
                </span>
              </template>
              <el-radio-group v-model="form.policy">
                <el-radio value="0">并发执行</el-radio>
                <el-radio value="1">顺序执行</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item>
              <template #label>
                <span>
                  <el-tooltip
                    content="执行级别影响分析、重试等操作的颗粒度"
                    placement="top"
                  >
                    <el-icon>
                      <question-filled />
                    </el-icon>
                  </el-tooltip>
                  执行级别
                </span>
              </template>
              <el-radio-group v-model="form.level">
                <el-radio value="0">用例级</el-radio>
                <el-radio value="1">步骤级</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col>
            <el-form-item prop="script">
              <template #label>
                <span>
                  <el-tooltip
                    content="说明：执行脚本用于实现执行细节，此处填写执行脚本路径"
                    placement="top"
                  >
                    <el-icon>
                      <question-filled />
                    </el-icon>
                  </el-tooltip>
                  执行脚本
                </span>
              </template>
              <y-code-editor v-model="form.script" language="python" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col>
            <el-form-item prop="plugin">
              <template #label>
                <span>
                  <el-tooltip
                    content="说明：执行插件用于实现执行细节，此处填写执行脚本路径"
                    placement="top"
                  >
                    <el-icon>
                      <question-filled />
                    </el-icon>
                  </el-tooltip>
                  执行插件
                </span>
              </template>
              <y-select
                v-model="form.plugin"
                placeholder="请选择执行插件"
                :optionsFunc="listJobPlugin"
              >
                <template #footer>
                  <el-button text bg size="small" @click="handleJobPlugins">
                    插件管理
                  </el-button>
                </template>
              </y-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row v-if="form.plugin">
          <el-col :span="24">
            <el-form-item prop="params">
              <template #label>
                <span>
                  <el-tooltip placement="top">
                    <template #content>
                      <div>
                        填写示例：{"username":"admin"}
                        <br />参数说明：参数请采用JSON格式
                      </div>
                    </template>
                    <el-icon>
                      <question-filled />
                    </el-icon>
                  </el-tooltip>
                  执行参数
                </span>
              </template>
              <y-code-editor v-model="form.params" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="定时任务" prop="cron">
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
      </div>
      <el-form-item label="备注" prop="remark">
        <el-input
          v-model="form.remark"
          type="textarea"
          :rows="5"
          placeholder="请输入备注信息"
        />
      </el-form-item>
    </el-form>
    <y-dialog
      title="Cron表达式生成器"
      v-model="openCron"
      append-to-body
      destroy-on-close
    >
      <crontab
        @submit="submitCronTab"
        @close="openCron = false"
        :expression="expression"
      >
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
import { listJobPlugin } from "@/api/tms/job/plugin";
import { listTestPlan } from "@/api/tms/testplan";
import { listEnv } from "@/api/oms/env";
import { listUser } from "@/api/sys/user";
import { listNode } from "@/api/oms/node";
import { treeselect } from "@/api/pms/module";
import Crontab from "@/components/Crontab";

const { proxy } = getCurrentInstance();
const { tms_job_type } = proxy.useDict("tms_job_type");

const router = useRouter();
const emit = defineEmits(["submited", "close"]);

const automate = ref(false);
const openCron = ref(false);
const expression = ref("");
const caseOptions = ref([]);
const caseRef = ref(null);
const caseExpand = ref(true);
const caseNodeAll = ref(false);
const caseCheckStrictly = ref(true);
const defaultParams = ref({});

const data = reactive({
  form: {},
  queryParams: {
    name: undefined,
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
    product: [{ required: true, message: "所属产品不能为空", trigger: "blur" }],
    nodes: [{ required: true, message: "执行节点不能为空", trigger: "blur" }],
    env: [{ required: true, message: "测试环境不能为空", trigger: "blur" }],
    tcs: [{ required: true, message: "执行用例不能为空", trigger: "blur" }],
    script: [{ required: true, message: "执行脚本不能为空", trigger: "blur" }],
  },
});

const { queryParams, form, rules } = toRefs(data);

const props = defineProps({
  id: { type: String, default: "" },
  operate: { type: String, default: "add" },
  getMethod: { type: Function, default: undefined },
  addMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 切换手动/测试任务/测试专项任务类型 */
function handleTypeChange(val) {
  automate.value = val === "1" ? true : false;
}

/** 选中产品信息变更事件 */
function changeProductOptions(val) {
  queryParams.value.product = val;
  treeselect(queryParams.value).then((response) => {
    caseOptions.value = response.data;
  });
}

/** 选中计划信息变更事件 */
function changeTestPlanOptions(val) {
  console.log("选中计划信息变更事件");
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
          handleTypeChange(form.value.type);
          queryParams.value.product = form.value.product.value;
          getTreeNodes(treeselect, form.value.tcs);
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
    tcs: [],
    type: "0",
    status: "0",
    script: "0",
    policy: "0",
    level: "0",
    params: JSON.stringify(defaultParams.value),
    script:
      'class Node:\r\n    """任务执行器"""\r\n    def main(self):\r\n        """主函数"""\r\n        pass',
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

/** 数据分析文件列表查询 */
function handleJobPlugins() {
  router.push({
    path: "/tms/job-plugin/index",
  });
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
  let checkedKeys = [];
  let checkedNodes = caseRef.value.getCheckedNodes();

  checkedNodes.forEach(function (node) {
    if (node.type == "TestCase") {
      checkedKeys.push(node.id);
    }
  });

  // 半选中的用例节点
  let halfCheckedKeys = [];
  let halfCheckedNodes = caseRef.value.getHalfCheckedNodes();
  halfCheckedNodes.forEach(function (node) {
    if (node.type == "TestCase") {
      halfCheckedKeys.push(node.id);
    }
  });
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

<style>
.tree-border {
  height: 400px;
  /* 设置容器的固定高度 */
  overflow-y: auto;
  /* 添加垂直滚动条，以防内容溢出 */
}
</style>
