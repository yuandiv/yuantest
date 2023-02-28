<template>
  <div :class="{ 'show': show }" class="header-search">
    <y-tree-select v-model="defaultProduct" :props="{ value: 'id', label: 'name', children: 'children' }"
      placeholder="请选择产品" :getOptions="listProduct" />
  </div>
</template>

<script setup>
import { listProduct } from "@/api/pms/product";

const defaultProduct = ref();

</script>

<style lang='scss' scoped>
.header-search {
  font-size: 0 !important;

  .search-icon {
    cursor: pointer;
    font-size: 18px;
    vertical-align: middle;
  }

  .header-search-select {
    font-size: 18px;
    transition: width 0.2s;
    width: 0;
    overflow: hidden;
    background: transparent;
    border-radius: 0;
    display: inline-block;
    vertical-align: middle;

    :deep(.el-input__inner) {
      border-radius: 0;
      border: 0;
      padding-left: 0;
      padding-right: 0;
      box-shadow: none !important;
      border-bottom: 1px solid #d9d9d9;
      vertical-align: middle;
    }
  }

  &.show {
    .header-search-select {
      width: 210px;
      margin-left: 10px;
    }
  }
}
</style>