<script setup name="YDatePicker">

</script>
<template>
    <el-date-picker value-format="YYYY-MM-DD" type="daterange" range-separator="-" start-placeholder="开始日期"
        end-placeholder="结束日期" v-bind="$attrs" />
</template>