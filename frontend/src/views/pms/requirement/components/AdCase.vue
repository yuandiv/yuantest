<template>
  <y-dialog @open="open" @close="emit('close')" width="1000px" append-to-body>
    <el-form ref="addCaseRef" :model="form" size="default" label-width="120px">
      <el-row>
        <el-col :span="24">
          <el-form-item label="选择用例" style="font-weight: bold">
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

<script setup name="AdCase">
import { treeselect } from "@/api/pms/module";

const { proxy } = getCurrentInstance();

const emit = defineEmits(["submited", "close"]);

const caseOptions = ref([]);
const caseRef = ref(null);
const caseExpand = ref(true);
const caseNodeAll = ref(false);
const caseCheckStrictly = ref(true);

const data = reactive({
  form: {},
  queryParams: {
    showcase: true,
    product: undefined,
  },
});

const { queryParams, form } = toRefs(data);

const props = defineProps({
  id: { type: String, default: "" },
  getMethod: { type: Function, default: undefined },
  updateMethod: { type: Function, default: undefined },
});

/** 打开对话框事件 */
function open() {
  props.getMethod(props.id).then((res) => {
    form.value = res.data;
    nextTick(() => {
      queryParams.value.product = form.value.product;
      const casesNodes = treeselect(queryParams.value);
      casesNodes.then((response) => {
        caseOptions.value = response.data;
        let checkedKeys = form.value.testcase_set;
        if (checkedKeys) {
          checkedKeys.forEach((v) => {
            nextTick(() => {
              caseRef.value.setChecked(v.value, true, false);
            });
          });
        }
      });
    });
  });
}

/** 重置Form方法 */
function reset() {
  handleCheckedTreeNodeAll();
}

/** 提交按钮事件 */
function submit() {
  proxy.$refs["addCaseRef"].validate((valid) => {
    if (valid) {
      form.value.reviewers = proxy.formatOptions(form.value.reviewers);
      form.value.testcase_set = getCaseAllCheckedKeys();
      props.updateMethod(form.value).then((res) => {
        proxy.$modal.msgSuccess("修改成功");
        submited();
      });
    }
  });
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

/** submited事件 */
function submited() {
  emit("submited");
  emit("close");
}
</script>
