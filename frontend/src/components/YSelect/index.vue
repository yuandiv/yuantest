<template>
  <el-select :v-loading="loading" @visible-change="visibleChange" style="width: 100%" filterable clearable>
    <el-option v-for="item in calculateItems" :key="item" :label="
      item.label
        ? item.label
        : item.username
          ? item.name + `(${item.username})`
          : item.name
    " :value="item.id ? item.id : item.value" />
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
    options: {},
    type: { type: String, default: "" },
    getOptions: { type: Function, default: undefined },
    params: { type: Object, default: { nopaginate: true } },
  },

  computed: {
    calculateItems() {
      return this.items ? this.items : this.options
    }
  },
  methods: {
    /** 获取选项列表 */
    visibleChange(val) {
      if (this.type == 'api') {
        if (val) {
          this.loading = true;
          this.getOptions(this.params).then((response) => {
            this.items = response.data;
            this.loading = false;
          });
        }
      }
    },
  },
};
</script>
