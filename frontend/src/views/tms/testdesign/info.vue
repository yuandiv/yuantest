<template>
  <div>
    <div :loading="loading" class="app-container">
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
            icon="Coin"
            @click="handleSave"
            v-hasPermi="['tms:testdesign:save']"
            >保存
          </el-button>
        </el-col>
      </el-row>
      <div>
        <y-mind :nodes="form.params" :filename="form.name" />
      </div>
    </div>
  </div>
</template>

<script setup name="TestDesignInfo">
import { getTestDesign } from "@/api/tms/testdesign";

const { proxy } = getCurrentInstance();

const loading = ref(false);

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

/** 获取计划详情 */
function getInfo() {
  loading.value = true;
  const id = proxy.$route.params.id;
  getTestDesign(id).then((response) => {
    form.value = response.data;
    loading.value = false;
  });
}

/** 返回按钮操作 */
function handleBack() {
  proxy.$router.back();
}

onMounted(() => {
  getInfo();
});
</script>
