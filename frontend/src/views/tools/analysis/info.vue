<template>
  <div class="app-container">
    <!-- 对象搜索 -->
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="源地址" prop="sip">
        <el-input v-model="queryParams.sip" placeholder="请输入源地址" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="源端口" prop="sport">
        <el-input v-model="queryParams.sport" placeholder="请输入源端口" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="目的地址" prop="dip">
        <el-input v-model="queryParams.dip" placeholder="请输入目的地址" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="目的端口" prop="dport">
        <el-input v-model="queryParams.dport" placeholder="请输入目的端口" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="协议" prop="proto">
        <el-input v-model="queryParams.proto" placeholder="请输入协议名称" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item label="描述" prop="info">
        <el-input v-model="queryParams.info" placeholder="请输入描述信息" clearable @keyup.enter="handleQuery" />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!-- 对象操作 -->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Back" @click="handleBack">返回</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="primary" plain icon="DataLine" @click="handleFlowAnalysis" v-hasPermi="['tools:analysis:list']">
          流量分析
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Tickets" @click="handleProtoAnalysis" v-hasPermi="['tools:analysis:list']">
          协议分析
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Files" @click="handleFileExtract" v-hasPermi="['tools:analysis:list']">
          文件提取
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Umbrella" @click="handleWarning" v-hasPermi="['tools:analysis:list']">
          异常告警
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Location" @click="handleIpMap" v-hasPermi="['tools:analysis:list']">
          访问地图
        </el-button>
      </el-col>
      <y-right-toolbar v-model:showSearch="showSearch" @queryTable="getList" :columns="columns" />
    </el-row>

    <!-- 对象列表 -->
    <el-table v-loading="loading" row-key="id" :data="infoList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="50" align="center" reserve-selection />
      <el-table-column label="序号" align="center" prop="index" width="100" />
      <el-table-column label="时间" align="center" prop="time" width="180" v-if="columns[0].visible" />
      <el-table-column label="源地址" align="center" prop="sip" width="180" v-if="columns[1].visible" />
      <el-table-column label="源端口" align="center" prop="sport" v-if="columns[2].visible" />
      <el-table-column label="目的地址" align="center" prop="dip" width="180" v-if="columns[3].visible" />
      <el-table-column label="目的端口" align="center" prop="dport" v-if="columns[4].visible" />
      <el-table-column label="协议" align="center" prop="proto" v-if="columns[5].visible" />
      <el-table-column label="长度" align="center" prop="length" v-if="columns[6].visible" />
      <el-table-column label="描述" align="center" prop="info" width="300" :show-overflow-tooltip="true"
        v-if="columns[7].visible" />
      <el-table-column label="操作" fixed="right" align="center" with="100">
        <template #default="scope">
          <el-tooltip content="详情" placement="top">
            <el-button link type="primary" icon="ChatLineRound" @click="handleDetail(scope.row)"
              v-hasPermi="['tools:analysis:detail']" />
          </el-tooltip>
          <el-tooltip content="下载" placement="top">
            <el-button link type="primary" icon="Download" @click="handleDownLoad(scope.row)"
              v-hasPermi="['tools:analysis:download']" />
          </el-tooltip>
        </template>
      </el-table-column>
    </el-table>

    <y-pagination v-show="total > 0" :total="total" v-model:page="queryParams.page" v-model:limit="queryParams.limit"
      @pagination="getList" />

    <!-- 添加或修改对话框 -->
    <flow-analysis title="流量统计" :file="route.query.file" v-model="openFlowAnalysis" @close="openFlowAnalysis = false">
    </flow-analysis>

    <proto-analysis title="流量统计" :file="route.query.file" v-model="openProtoAnalysis" @close="openProtoAnalysis = false">
    </proto-analysis>
  </div>
</template>

<script setup name="AnalysisInfo">
import { listAnalysisInfo } from "@/api/tools/analysis/info";
import FlowAnalysis from "./components/FlowAnalysis";
import ProtoAnalysis from "./components/ProtoAnalysis";

const { proxy } = getCurrentInstance();
const route = useRoute()


const ids = ref([]);
const idsn = ref([]);
const total = ref(0);
const single = ref(true);
const loading = ref(true);
const infoList = ref([]);
const multiple = ref(true);
const showSearch = ref(false);
const openFlowAnalysis = ref(false)
const openProtoAnalysis = ref(false)

// 列显隐信息
const columns = ref([
  { key: 0, label: `时间`, visible: true },
  { key: 1, label: `源地址`, visible: true },
  { key: 2, label: `源端口`, visible: true },
  { key: 3, label: `目的地址`, visible: true },
  { key: 4, label: `目的端口`, visible: true },
  { key: 5, label: `协议`, visible: true },
  { key: 6, label: `长度`, visible: true },
  { key: 7, label: `描述`, visible: true },
]);

const data = reactive({
  queryParams: {
    file: route.query.file,
    page: 1,
    limit: 10,
  },
});

const { queryParams } = toRefs(data);

/** 查询岗位列表 */
function getList() {
  loading.value = true;
  listAnalysisInfo(queryParams.value).then((response) => {
    infoList.value = response.data;
    total.value = response.total;
    loading.value = false;
  });
}

// 返回按钮
function handleBack() {
  proxy.$router.back();
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.page = 1;
  getList();
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef");
  handleQuery();
}
/** 多选框选中数据 */
function handleSelectionChange(selection) {
  ids.value = selection.map((item) => item.id);
  idsn.value = selection.map((item) => item.name);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** 流量分析视图 */
function handleFlowAnalysis() {
  openFlowAnalysis.value = true;
}

/** 协议分析视图 */
function handleProtoAnalysis() {
  openProtoAnalysis.value = true;
}

/** 文件提取视图 */
function handleFileExtract() {

}

/** 异常告警视图 */
function handleWarning() {

}

/** 访问地图视图 */
function handleIpMap() {

}

/** 删除按钮操作 */
function handleDetail(row) {

}

/** 下载按钮操作 */
function handleDownLoad(row) {
  let url = row.url
  proxy.download(
    "tools/analysis/file/download/",
    {
      url,
    },
    row.name
  );
}
getList();
</script>
