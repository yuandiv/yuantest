<script setup name="YToolbar">
import { isEmpty } from '@/utils/validate'

const { proxy } = getCurrentInstance()

const props = defineProps({
  // 生成工具栏按钮布局
  toolbarSchema: { type: Array, default: [] },
  // 生成查询表单布局
  querySchema: { type: Array, default: [] },
  // 查询参数
  queryParams: { type: Object, default: {} },
  // 穿梭框数据
  transferData: { type: Array, default: [] },
  // 导入参数
  importParams: { type: Object, default: {} },
  // 导出参数
  exportParams: { type: Object, default: {} },
  // 是否展示查询按钮
  search: { type: Boolean, default: true },
  // 按钮间隔
  gutter: { type: Number, default: 10 },
})

const emits = defineEmits(['refresh']);


const showSearch = ref(false);
// 显隐数据
const valueTransfer = ref([]);
// 弹出穿梭框标题
const titleTransfer = ref("显示/隐藏");
// 是否显示弹出层
const openTransfer = ref(false);
// 弹出导入对话框标题
const titleImport = ref("");
// 是否显示导入对话框
const openImport = ref(false);

const style = computed(() => {
  const ret = {};
  if (props.gutter) {
    ret.marginRight = `${props.gutter / 2}px`;
  }
  return ret;
});

// 搜索
function toggleSearch() {
  showSearch.value = !showSearch.value
}

// 刷新
function handleRefresh() {
  emits("refresh");
}

// 右侧列表元素变化
function transferDataChange(data) {
  for (let item in props.transferData) {
    const key = props.transferData[item].key;
    props.transferData[item].visible = !data.includes(key);
  }
}

// 上传
function handleImport() {
  openImport.value = true;
}

// 打开显隐列dialog
function handleTransfer() {
  openTransfer.value = true;
}

/** 导入文件 */
function submitImport() {
  proxy.$refs["importRef"].submit();
};

/** 导入成功事件 */
function submitedImport() {
  openImport.value = false;
  handleRefresh();
}

// 显隐列初始默认隐藏列
for (let item in props.transferData) {
  if (props.transferData[item].visible === false) {
    valueTransfer.value.push(parseInt(item));
  }
}
</script>

<template>
  <div>
    <y-form ref="queryRef" v-show="showSearch" :model="queryParams" :schema="querySchema" :inline="true" :isGrid="false"
      label-width="68px" v-bind="$attrs" />

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5" v-for="item in toolbarSchema">
        <el-button plain :type="item.type" :icon="item.icon" :disabled="item.disabled" @click="item.click"
          :v-hasPermi="item.permission">{{
            item.text }}
        </el-button>
      </el-col>
      <div class="top-right-btn" :style="style">
        <el-tooltip class="item" effect="dark" :content="showSearch ? '隐藏搜索' : '显示搜索'" placement="top" v-if="search">
          <el-button circle icon="Search" @click="toggleSearch()" />
        </el-tooltip>
        <el-tooltip class="item" effect="dark" content="刷新" placement="top">
          <el-button circle icon="Refresh" @click="handleRefresh()" />
        </el-tooltip>
        <el-tooltip class="item" effect="dark" content="导入" placement="top" v-if="!isEmpty(importParams)">
          <el-button circle icon="Upload" @click="handleImport()" />
        </el-tooltip>
        <el-tooltip class="item" effect="dark" content="导出" placement="top" v-if="!isEmpty(exportParams)">
          <y-export v-bind="$attrs" />
        </el-tooltip>
        <el-tooltip class="item" effect="dark" content="显隐列" placement="top" v-if="!isEmpty(transferData)">
          <el-button circle icon="Menu" @click="handleTransfer()" />
        </el-tooltip>
      </div>
    </el-row>
    <!-- 显隐列 -->
    <el-dialog :title="titleTransfer" v-model="openTransfer" append-to-body>
      <el-transfer :titles="['显示', '隐藏']" v-model="valueTransfer" :data="transferData"
        @change="transferDataChange"></el-transfer>
    </el-dialog>
    <!-- 导入-->
    <el-dialog :title="titleImport" v-model="openImport" width="400px" append-to-body>
      <y-import ref="importRef" @submited="submitedImport" v-bind="$attrs" />
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitImport">确 定</el-button>
          <el-button @click="openImport = false">取 消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<style lang='scss' scoped>
:deep(.el-transfer__button) {
  border-radius: 50%;
  display: block;
  margin-left: 0px;
}

:deep(.el-transfer__button:first-child) {
  margin-bottom: 10px;
}

.my-el-transfer {
  text-align: center;
}
</style>