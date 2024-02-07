<script setup>
import { useClipboard } from '@vueuse/core'
import * as regPresetsObj from '@/utils/regexp.js'

// 正则表达式对象
const reg = ref(null)
// 正则表达式字符串
const regStr = ref('')
// 正则表达式修饰符
const regFlag = ref([])
// 预设自动搜索
const auto = ref(true)
// 正则预设列表
const regPresets = ref([])
// 待匹配字符串
const matchStr = ref('')
// 可视化
const visualization = ref(true)
// 可视化组件实例
const regVisualizationRef = ref(null)

const { text, copy, copied, isSupported } = useClipboard({ source: reg })


watchEffect(() => {
    try {
        reg.value = regStr.value
            ? new RegExp(regStr.value, regFlag.value.join(''))
            : null
    } catch (err) {
        reg.value = null
    }
});

// 正则预设匹配方法
const regPresetMatch = value => {
    if (value && auto.value) {
        regPresets.value = [...Object.values(regPresetsObj)]
            .filter(r => r.name.includes(value) || r.source.includes(value))
            .map(v => {
                return {
                    label: v.name,
                    regexp: v,
                    value: v.source
                }
            })
    } else {
        regPresets.value = []
    }
};

// 正则预设选中方法
const regPresetSelect = r => {
    let selected = regPresets.value.find(v => v.value === r)
    if (selected) regFlag.value = selected.regexp.flags.split('')
};

// 匹配结果
const matchingResults = computed(
    () => matchStr.value.match(reg.value)?.filter(v => v) || []
);

// 匹配结果格式化
const matchingFormat = computed(() => {
    let res = '',
        str = matchStr.value
    let n = 1
    matchingResults.value.forEach(v => {
        if (n > 4) n = 1
        let matchStr = str.substr(0, v.length + str.indexOf(v))
        str = str.substr(v.length + str.indexOf(v))
        res += matchStr.replace(
            v,
            `<span class="matching matching${n}">${v}</span>`
        )
        n++
    })

    return res + str
});

// 导出正则可视化图片
const exportRegVisualizationToImg = () => {
    regVisualizationRef.value && regVisualizationRef.value?.exportImage()
};

// Copy正则到剪贴板
const regCopy = async () => {
    if (!isSupported.value) return AMessage.info('不支持复制')
    await copy()
    AMessage.success('复制成功：' + text.value)
};
</script>
<template>
    <div class="app-container">
        <div class="regex-container">
            <el-tooltip class="el-button" :content="`点击${auto ? '关闭' : '开启'}预设正则自动匹配`" position="bottom">
                <el-button @click="auto = !auto">
                    <template #icon>
                        <el-icon :color="auto ? '#409EFC' : ''">
                            <MagicStick />
                        </el-icon>
                    </template>
                </el-button>
            </el-tooltip>

            <el-autocomplete class="autocomplete-container" v-model="regStr" :data="regPresets" @search="regPresetMatch"
                @select="regPresetSelect" :placeholder="`请输入正则表达式${auto ? '或输入文字选择自动匹配的预设正则' : ''
                    }`" allow-clear>
                <template #prepend>
                    <el-tooltip :content="reg ? '正则表达式正确' : '正则表达式有误'" position="bottom" mini>
                        <Minus v-if="!reg" />
                        <FullScreen v-else />
                    </el-tooltip>

                    <span class="ml-5px">/</span>
                </template>
                <template #append>
                    <span> /{{ reg?.flags || regFlag?.join('') }}</span>
                </template>
            </el-autocomplete>

            <el-popover title="选择修饰符" placement="bottom" width="300">
                <template #reference>
                    <el-button>
                        <template #icon>
                            <el-icon :color="regFlag.length > 0 ? '#409EFC' : ''">
                                <Filter />
                            </el-icon>
                        </template>
                    </el-button>
                </template>
                <div class="min-w-200px">
                    <el-checkbox-group v-model="regFlag" direction="vertical">
                        <el-checkbox value="g"> -g：全局匹配 </el-checkbox>
                        <el-checkbox value="i"> -i：忽略大小写</el-checkbox>
                        <el-checkbox value="m"> -m：多行匹配</el-checkbox>
                        <el-checkbox value="s"> -s：特殊字符. 包含换行符</el-checkbox>
                    </el-checkbox-group>
                </div>
            </el-popover>

            <el-tooltip :content="`点击${visualization ? '关闭' : '开启'}可视化解析`" position="bottom">
                <el-button @click="visualization = !visualization">
                    <template #icon>
                        <View v-if="visualization" />
                        <Hide v-else />
                    </template>
                </el-button>
            </el-tooltip>

            <el-tooltip content="下载解析图片" position="bottom">
                <el-button v-if="visualization && reg" @click="exportRegVisualizationToImg">
                    <template #icon>
                        <Download />
                    </template>
                </el-button>
            </el-tooltip>

            <el-tooltip content="点击复制正则表达式" position="bottom">
                <el-button v-if="reg" @click="regCopy">
                    <template #icon>
                        <DocumentCopy />
                    </template>
                </el-button>
            </el-tooltip>
        </div>
        <div>
            <el-input type="textarea" v-model="matchStr" default-value="" placeholder="请输入要匹配的字符串" :rows="6"
                :autosize="{ minRows: 6, maxRows: 10 }" />

            <div style="border: 1px;min-height: 100px;" v-html="matchingFormat || '无匹配结果'"></div>

            <div v-if="matchingResults.length > 0" style="background-color: gainsboro;">
                <div>共 {{ matchingResults.length }} 处匹配：</div>
                <div v-for="(res, i) of matchingResults" :key="i">{{ res }}</div>
            </div>
        </div>
    </div>
</template>
<style>
.regex-container {
    /* 防止换行 */
    white-space: nowrap;
    display: flex;
    /* 设置组件之间的间距 */
    margin-right: 10px;
}

.regex-container>*:last-child {
    /* 最后一个组件不设置右边距 */
    margin-right: 0;
}

.autocomplete-container {
    width: 100%;
    margin-bottom: 20px;
}

.el-button+.el-button {
    margin-left: 0px;
}
</style>