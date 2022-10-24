<template>
  <el-select
    :v-loading="loading"
    @visible-change="getOptions"
    style="width: 100%"
    filterable
    clearable
  >
    <el-option
      v-for="item in items"
      :key="item.id"
      :label="
        item.label
          ? item.label
          : item.username
          ? item.name + `(${item.username})`
          : item.name
      "
      :value="item.id"
    />
  </el-select>
</template>
<script>
export default {
  name: "YSelect",
  data() {
    return {
      items: [],
      loading: false,
    };
  },
  props: {
    options: { type: Function, default: undefined },
    params: { type: Object, default: { nopaginate: true } },
  },
  methods: {
    /** 获取选项列表 */
    getOptions(val) {
      if (val) {
        this.loading = true;
        this.options(this.params).then((response) => {
          this.items = response.data;
          this.loading = false;
        });
      }
    },
  },
};
</script>
