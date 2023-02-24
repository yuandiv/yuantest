<template>
    <div class="top-right-btn">
        <el-row>
            <el-tooltip class="item" effect="dark" content="版本" placement="top">
                <el-dropdown @command="command" class="el-button" max-height="300px" trigger="click">
                    <span>
                        #{{ prefix }}<el-icon><arrow-down /></el-icon>
                    </span>
                    <template #dropdown>
                        <el-dropdown-menu>
                            <el-dropdown-item :command="history" v-for="(history, index) in historys">#{{ index
                            }}</el-dropdown-item>
                        </el-dropdown-menu>
                    </template>
                </el-dropdown>
            </el-tooltip>
        </el-row>
    </div>
</template>
  
<script setup>
const props = defineProps({
    prefix: { type: Number },
    historys: { type: Array },
    command: { type: Function },
})
</script>