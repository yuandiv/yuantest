<template>
  <div>
    <div class="app-container">
      <!--对象操作-->
      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="Back" @click="handleBack">
            返回
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="success"
            plain
            icon="Refresh"
            @click="handleRefresh"
            v-hasPermi="['tms:testdesign:query']"
            >刷新
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="success"
            plain
            icon="Coin"
            @click="handleSave"
            v-hasPermi="['tms:testdesign:save']"
            >保存
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-dropdown
            @command="handleCommand"
            v-hasPermi="['tms:testdesign:export']"
          >
            <el-button type="warning" plain icon="Download">
              导出<el-icon class="el-icon--right"><arrow-down /></el-icon>
            </el-button>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="json">JSON</el-dropdown-item>
                <el-dropdown-item command="png">PNG</el-dropdown-item>
                <el-dropdown-item command="svg">SVG</el-dropdown-item>
                <el-dropdown-item command="pdf">PDF</el-dropdown-item>
                <el-dropdown-item command="png">PNG</el-dropdown-item>
                <el-dropdown-item command="xmind">XMind</el-dropdown-item>
                <el-dropdown-item command="md">MarkDown</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </el-col>
      </el-row>
      <div v-loading="loading">
        <y-mind
          ref="designMindRef"
          :params="form.params"
          :filename="form.name"
        />
      </div>
    </div>
  </div>
</template>

<script setup name="TestDesignInfo">
import { getTestDesign, updateTestDesign } from "@/api/tms/testdesign";

const { proxy } = getCurrentInstance();

const loading = ref(false);

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

/** 获取计划详情 */
async function getInfo() {
  loading.value = true;
  const id = proxy.$route.params.id;

  try {
    const response = await getTestDesign(id);
    form.value = response.data;
  } catch (error) {
    console.error("Failed to fetch test design:", error);
    // 这里可以处理错误，比如显示错误信息给用户
  } finally {
    loading.value = false; // 确保加载状态被设置为false，无论请求成功或失败
  }
}

/** 返回按钮操作 */
function handleBack() {
  proxy.$router.back();
}

/** 刷新按钮操作 */
async function handleRefresh() {
  await getInfo();
}

/** 保存按钮操作 */
async function handleSave() {
  try {
    const mindData = proxy.$refs.designMindRef.getMindData();
    if (!mindData) {
      proxy.$modal.msgError("无有效数据保存");
      return;
    }

    form.value.params = mindData;
    await updateTestDesign(form.value);
    proxy.$modal.msgSuccess("保存成功");
  } catch (error) {
    console.error("保存失败:", error);
    proxy.$modal.msgError("保存失败，请稍后再试");
  }
}

/** 导出按钮操作 */
function handleCommand(type) {
  proxy.$refs.designMindRef.exportMindMap(type);
}

onMounted(async () => {
  await getInfo();
});
</script>
