
<script setup name="Com">

const props = defineProps({
    col: {
        type: Object,
        default: {},
    },
    scope: {
        type: Object,
        default: {},
    },
});

const component = computed(() => {
    return props.col.component
})
</script>
<template>
    <router-link v-if="component.name === 'Router'" :to="component.to + scope.row.id" class="link-type">
        <span>{{ scope.row.name }}</span>
    </router-link>
    <dict-tag v-else-if="component.name === 'Tag'" :options="component.options" :value="scope.row[col.prop]" />
    <span v-else-if="component.name === 'Span'">{{ component.formater(scope.row) }}</span>
    <el-switch v-else-if="component.name === 'Switch'" v-model="scope.row[col.prop]"
        :active-value="component.active ? component.active : '0'"
        :inactive-value="component.inactive ? component.inactive : '1'" @change="component.change(scope.row)" />
    <el-tooltip v-else-if="component.name === 'Button'" v-for="operation in component.operations"
        :content="operation.tooltip" placement="top">
        <el-button link type="primary" :icon="operation.icon" @click="operation.click(scope.row)"
            :v-hasPermi="operation.permission">
        </el-button>
    </el-tooltip>
</template>