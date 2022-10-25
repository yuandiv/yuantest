<template>
  <el-select :v-loading="loading" @visible-change="visibleChange" style="width: 100%" filterable clearable>

    <el-option v-for="item in (items ? items : options)" :key="item.id"
      :label="item.label? item.label: item.username ? item.name + `(${item.username})`: item.name" :value="item.id" />
  </el-select>
</template>
<script>
export default {
  name: "YSelect",
  data() {
    return {
      items: undefined,
      loading: false,
    };
  },
  props: {
    isDict: { type: Boolean, default: false },
    options: {},
    getOptions: { type: Function, default: undefined },
    params: { type: Object, default: { nopaginate: true } },
  },
  methods: {
    /** 获取选项列表 */
    visibleChange(val) {
      if (val) {
        this.loading = true;
        this.getOptions(this.params).then((response) => {
          this.items = response.data;
          this.loading = false;
        });
      }
    },
  },
  mounted() {
    console.log(this.options)
    console.log(this.items)
  }
};
</script>
