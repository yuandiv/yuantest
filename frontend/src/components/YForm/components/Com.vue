
<script setup name="Com">
import YRadio from "@/components/YRadio"
import YButton from "@/components/YButton"
import YInput from "@/components/YInput"
import YInputNumber from "@/components/YInputNumber"
import YSelect from "@/components/YSelect"
import YTreeSelect from "@/components/YTreeSelect"
import YDatePicker from "@/components/YDatePicker"
import YTree from "@/components/YTree"

const props = defineProps({
    // 表单元素对象
    component: { type: Object, default: {} },
});

const components = {
    YRadio,
    YInput,
    YInputNumber,
    YSelect,
    YButton,
    YTreeSelect,
    YDatePicker,
    YTree,
}
</script>
<template>
    <component :is="components[props.component.name]" v-bind="props.component" />
</template>