<template>
  <el-form
    :model="form"
    label-position="top"
    size="default"
    label-width="120px"
  >
    <el-row :gutter="10" v-for="row in rows">
      <el-col :span="24 / row.length" v-for="col in row">
        <el-form-item :label="col.label" :prop="col.prop">
          <y-select
            v-if="col.component === 'Select'"
            v-model="form[col.prop]"
            :placeholder="col.placeholder"
            :options="col.options"
            :params="col.params"
            @change="col.change"
          />
          <y-radio
            v-else-if="col.component === 'Radio'"
            v-model="form[col.prop]"
            :options="col.options"
          />
          <el-input
            v-else="col.component === 'Input'"
            v-model="form[col.prop]"
            :type="col.type"
            :placeholder="col.placeholder"
          />
        </el-form-item>
      </el-col>
    </el-row>
  </el-form>
</template>

<script>
import YSelect from "@/components/YSelect";
import YRadio from "@/components/YRadio";

export default {
  name: "YForm",
  components: { YSelect, YRadio },
  data() {
    return {};
  },
  props: {
    form: { type: Object, default: {} },
    rows: { type: Array, default: [] },
  },
  methods: {},
};
</script>
