<template>
  <y-select
    v-if="col.com === 'Select'"
    v-model="col.model"
    :placeholder="col.placeholder"
    :options="col.options"
    :params="col.params"
    @change="col.change"
  />
  <y-radio v-else-if="col.com==='Radio'"
  v-model="col.model"
  :options="col.options"
  />
  <el-input
    v-else="col.com === 'Input'"
    v-model="col.name"
    :type="col.type"
    :placeholder="col.placeholder"
  />
</template>
<script>
import YSelect from "@/components/YSelect";
import YRadio from "@/components/YRadio";

export default {
  name: "Com",
  components: { YSelect,YRadio },
  props: {
    col: {
      type: Object,
      default: {},
    },
  },
};
</script>
