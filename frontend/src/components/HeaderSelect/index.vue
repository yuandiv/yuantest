<template>
  <div v-if="productNeeded" class="header-search">
    <el-tooltip content="产品管理">
      <el-button link circle icon="Setting" @click="handleProductManage" />
    </el-tooltip>
    <el-tooltip content="产品选择">
      <el-select v-model="product" placeholder="请选择产品" :getOptions="listProduct" @visible-change="visibleChange"
        @change="handleProductChanged">
        <template #prepend>
          <el-button :icon="Search" />
        </template>
        <el-option-group label="产品列表">
          <el-option v-for="item in productOptions" :key="item.id" :label="item.name" :value="item.id" />
        </el-option-group>
      </el-select>
    </el-tooltip>
  </div>
</template>

<script setup>
import { isUUID } from '@/utils/validate'
import { getProduct, listProduct } from "@/api/pms/product";
const { proxy } = getCurrentInstance();
const router = useRouter();

const props = defineProps({
  productNeeded: { type: Boolean, default: true }
})

const loading = ref(false);
const product = ref();
const productOptions = ref([]);

/** 获取选项列表 */
function visibleChange(val) {
  if (val) {
    loading.value = true;
    listProduct({ nopaginate: true }).then((response) => {
      productOptions.value = response.data;
      loading.value = false;
    });
  }
}

/** 产品选择事件 */
function handleProductChanged(val) {
  localStorage.setItem('product', val)
}

/** 初始化选中产品 */
function initSelectedProduct() {
  var id = localStorage.getItem('product')
  if (isUUID(id)) {
    getProduct(id).then((res) => {
      product.value = { value: res.data.id, label: res.data.name }
    }).catch(() => {
      proxy.$modal.msgWarning("未查询到产品信息");
    });
  } else {
    autoSelectedProduct()
  }

}

/** 自动获取第一个产品对象 */
function autoSelectedProduct() {
  listProduct().then((res) => {
    if (res.data.length > 0) {
      localStorage.setItem('product', res.data[0].id)
      product.value = { value: res.data[0].id, label: res.data[0].name }
    } else {
      proxy.$modal.msgWarning("未查询到产品信息");
    }
  }).catch((r) => {
    proxy.$modal.msgError("获取产品信息失败\n" + r);
  });
}

function handleProductManage() {
  router.push("/pms/product/");
}

initSelectedProduct()
</script>

<style lang='scss' scoped>
.header-search {
  font-size: 2 !important;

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