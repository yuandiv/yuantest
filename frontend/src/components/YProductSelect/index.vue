<template>
  <el-select
    v-model="selectedId"
    filterable
    placeholder="请选择产品"
    class="product-select"
    @change="handleChange"
  >
    <el-option
      v-for="item in productStore.productList"
      :key="item.id"
      :label="item.name"
      :value="item.id"
    />
    <template #empty>
      <div class="product-select__empty">暂无产品</div>
    </template>
    <template #footer>
      <div class="product-select__footer" @click="goProductlist">
        <el-icon><Setting /></el-icon>
        <span>产品管理</span>
      </div>
    </template>
  </el-select>
</template>

<script setup>
import { Setting } from "@element-plus/icons-vue";
import useProductStore from "@/store/modules/product";

const router = useRouter();
const productStore = useProductStore();

const selectedId = computed({
  get: () => productStore.currentProduct?.id || null,
  set: () => {},
});

function handleChange(val) {
  const product = productStore.productList.find((p) => p.id === val);
  if (product) {
    productStore.setCurrentProduct(product);
  }
}

function goProductlist() {
  const id = productStore.currentProduct?.id;
  if (id) {
    router.push(`/pms/product`);
  }
}
</script>

<style lang="scss" scoped>
.product-select {
  width: 200px;
  min-width: 200px;

  :deep(.el-select__wrapper) {
    width: 200px;
    min-width: 200px;
    box-shadow: none !important;
    border: 1px solid var(--el-border-color);
    border-radius: var(--el-border-radius-base);
    background: transparent !important;
    transition: border-color 0.2s;

    &:hover {
      border-color: var(--el-border-color-hover);
    }

    &.is-focused {
      border-color: var(--el-color-primary);
    }
  }

  :deep(.el-input__inner) {
    font-size: 14px;
  }

  :deep(.el-input__suffix) {
    .el-icon {
      font-size: 14px;
    }
  }
}

.product-select__empty {
  padding: 10px 0;
  text-align: center;
  color: var(--el-text-color-secondary);
  font-size: 13px;
}

.product-select__footer {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 4px;
  padding: 8px 0;
  border-top: 1px solid var(--el-border-color-light);
  cursor: pointer;
  color: var(--el-text-color-regular);
  font-size: 13px;
  transition: color 0.2s;

  &:hover {
    color: var(--el-color-primary);
  }
}
</style>
