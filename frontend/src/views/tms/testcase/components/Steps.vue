<template>
  <el-table
    v-loading="props.loading"
    :data="props.steps || []"
    border
    style="width: 100%"
  >
    <el-table-column prop="id" label="编号" width="60" />
    <el-table-column
      label="步骤"
      align="center"
      prop="step"
      :show-overflow-tooltip="true"
    >
      <template #default="scope">
        <el-input v-model="scope.row.step" type="textarea" :rows="1" />
      </template>
    </el-table-column>
    <el-table-column
      label="预期"
      align="center"
      prop="exp"
      :show-overflow-tooltip="true"
    >
      <template #default="scope">
        <el-input v-model="scope.row.exp" type="textarea" :rows="1" />
      </template>
    </el-table-column>
    <el-table-column label="操作" fixed="right" align="center" width="80">
      <template #default="scope">
        <el-tooltip content="添加" placement="top">
          <el-button
            link
            type="primary"
            icon="Plus"
            @click="handleStepAdd(scope.row)"
          ></el-button>
        </el-tooltip>
        <el-tooltip content="删除" placement="top">
          <el-button
            link
            type="primary"
            icon="Minus"
            @click="handleStepDel(scope.row)"
          >
          </el-button>
        </el-tooltip>
      </template>
    </el-table-column>
  </el-table>
  <el-button
    icon="ArrowDownBold"
    class="mt-4"
    style="width: 100%"
    @click="handleAddStep"
    >添加步骤</el-button
  >
</template>

<script setup name="Steps">
const props = defineProps({
  steps: {},
  type: undefined,
  module: undefined,
  loading: false,
});

/** 添加测试用例步骤 */
function handleStepAdd(row) {
  const step = {
    id: row.id + 1,
    step: "",
    exp: "",
  };
  props.steps.splice(row.id, 0, step);
  props.steps.map(comfortList);
}

/** 添加测试用例步骤 */
function handleAddStep() {
  const step = {
    id: props.steps.length + 1,
    step: "",
    exp: "",
  };
  props.steps.push(step);
}

/** 删除测试用例步骤 */
function handleStepDel(row) {
  props.steps.splice(row.id - 1, 1);
  props.steps.map(comfortList);
}

/** 序列化列表中Id字段 */
function comfortList(v, i, a) {
  v.id = i + 1;
}
</script>
