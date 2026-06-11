<template>
  <div class="app-container">
    <el-card shadow="never">
      <template #header>
        <div style="display: flex; justify-content: space-between; align-items: center;">
          <span>质量标准配置</span>
          <div>
            <el-button type="warning" plain @click="handleReset" :loading="resetting">重置为默认</el-button>
            <el-button type="primary" @click="handleSave" :loading="saving">保存</el-button>
          </div>
        </div>
      </template>

      <el-tabs v-model="activeTab">
        <!-- 方法论配置 -->
        <el-tab-pane label="测试方法论" name="methodologies">
          <el-table :data="standard.methodologies" border stripe>
            <el-table-column label="启用" width="70" align="center">
              <template #default="{ row }">
                <el-switch v-model="row.enabled" />
              </template>
            </el-table-column>
            <el-table-column label="前缀" prop="prefix" width="70" />
            <el-table-column label="名称" prop="name" width="140" />
            <el-table-column label="类别" width="120">
              <template #default="{ row }">
                <el-tag :type="row.category === 'specification_based' ? 'primary' : 'warning'" size="small">
                  {{ row.category === 'specification_based' ? '基于规格' : '基于经验' }}
                </el-tag>
              </template>
            </el-table-column>
            <el-table-column label="ISTQB参考" prop="istqb_ref" width="100" />
            <el-table-column label="定义" prop="definition" show-overflow-tooltip />
            <el-table-column label="用例策略" prop="case_strategy" width="200" show-overflow-tooltip />
          </el-table>
        </el-tab-pane>

        <!-- 评估指标配置 -->
        <el-tab-pane label="评估指标" name="metrics">
          <el-table :data="metricsList" border stripe>
            <el-table-column label="启用" width="70" align="center">
              <template #default="{ row }">
                <el-switch v-model="row.enabled" />
              </template>
            </el-table-column>
            <el-table-column label="指标名称" prop="name" width="140" />
            <el-table-column label="描述" prop="description" show-overflow-tooltip />
            <el-table-column label="基线" width="100">
              <template #default="{ row }">
                <el-input-number v-model="row.baseline" :min="0" :max="1" :step="0.05" :precision="2" size="small" style="width: 90px" />
              </template>
            </el-table-column>
            <el-table-column label="权重" width="100">
              <template #default="{ row }">
                <el-input-number v-model="row.weight" :min="0" :max="1" :step="0.05" :precision="2" size="small" style="width: 90px" />
              </template>
            </el-table-column>
            <el-table-column label="标准参考" prop="standard_ref" width="180" show-overflow-tooltip />
          </el-table>
        </el-tab-pane>

        <!-- 命名规范 -->
        <el-tab-pane label="命名规范" name="naming">
          <el-descriptions :column="1" border>
            <el-descriptions-item label="命名格式">
              {{ standard.naming_convention?.format || '-' }}
            </el-descriptions-item>
          </el-descriptions>
          <h4 style="margin: 16px 0 8px;">前缀映射</h4>
          <el-table :data="prefixMappingList" border stripe>
            <el-table-column label="方法论" prop="methodology" width="200" />
            <el-table-column label="前缀" prop="prefix" width="100" />
          </el-table>
        </el-tab-pane>

        <!-- 优先级矩阵 -->
        <el-tab-pane label="优先级矩阵" name="priority">
          <el-table :data="priorityList" border stripe>
            <el-table-column label="优先级" prop="level" width="100" />
            <el-table-column label="描述" prop="description" />
            <el-table-column label="风险" prop="risk" width="200" />
          </el-table>
        </el-tab-pane>
      </el-tabs>
    </el-card>
  </div>
</template>

<script setup name="QualityStandard">
import { getQualityStandard, updateQualityStandard, resetQualityStandard } from "@/api/tools/ai";

const { proxy } = getCurrentInstance();

const loading = ref(false);
const saving = ref(false);
const resetting = ref(false);
const activeTab = ref("methodologies");
const standard = ref({
  methodologies: [],
  metrics: {},
  naming_convention: { prefix_mapping: {}, format: "" },
  priority_matrix: {},
});

// 计算属性：将 metrics 对象转为列表
const metricsList = computed(() => {
  const metrics = standard.value.metrics || {};
  return Object.entries(metrics).map(([key, val]) => ({
    key,
    ...val,
  }));
});

// 计算属性：前缀映射列表
const prefixMappingList = computed(() => {
  const mapping = standard.value.naming_convention?.prefix_mapping || {};
  return Object.entries(mapping).map(([methodology, prefix]) => ({
    methodology,
    prefix,
  }));
});

// 计算属性：优先级列表
const priorityList = computed(() => {
  const matrix = standard.value.priority_matrix || {};
  return Object.entries(matrix).map(([level, val]) => ({
    level,
    description: val.description || "",
    risk: val.risk || "",
  }));
});

/** 加载质量标准 */
async function loadStandard() {
  loading.value = true;
  try {
    const res = await getQualityStandard();
    standard.value = res.data || {};
  } catch (e) {
    proxy.$modal.msgError("加载质量标准失败");
  } finally {
    loading.value = false;
  }
}

/** 保存质量标准 */
async function handleSave() {
  saving.value = true;
  try {
    // 将 metricsList 转回对象格式
    const metrics = {};
    metricsList.value.forEach((item) => {
      const key = item.key;
      metrics[key] = {
        name: item.name,
        description: item.description,
        baseline: item.baseline,
        weight: item.weight,
        category: item.category,
        standard_ref: item.standard_ref,
        enabled: item.enabled,
      };
    });

    await updateQualityStandard({
      methodologies: standard.value.methodologies,
      metrics,
      naming_convention: standard.value.naming_convention,
      priority_matrix: standard.value.priority_matrix,
    });
    proxy.$modal.msgSuccess("保存成功");
  } catch (e) {
    proxy.$modal.msgError("保存失败");
  } finally {
    saving.value = false;
  }
}

/** 重置为默认 */
async function handleReset() {
  resetting.value = true;
  try {
    const res = await resetQualityStandard();
    standard.value = res.data || {};
    proxy.$modal.msgSuccess("已重置为默认标准");
  } catch (e) {
    proxy.$modal.msgError("重置失败");
  } finally {
    resetting.value = false;
  }
}

onMounted(() => {
  loadStandard();
});
</script>
