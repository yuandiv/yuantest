<template>
  <div>
    <el-row :gutter="10" v-for="row in rows">
        <el-col :span="24/row.length" v-for="col in row">
        <el-form-item :label="col.label" :prop="col.prop">
          <Com :col="col.component" />
        </el-form-item>
      </el-col>
    </el-row>
  </div>
</template>

<script>
import Com from "./components/Com";

export default {
  name: "YForm",
  components: { Com },
  props: {
    rows: {
      type: Array,
      default: [],
    },
  },
  methods: {},
};
</script>
