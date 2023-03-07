import { createApp } from 'vue'

import Cookies from 'js-cookie'

import ElementPlus from 'element-plus'
import locale from 'element-plus/lib/locale/lang/zh-cn' // 中文语言

import '@/assets/styles/index.scss' // global css

import App from './App'
import store from './store'
import router from './router'
import directive from './directive' // directive


// 注册指令
import plugins from './plugins' // plugins
import { download } from '@/utils/request'

// svg图标
import 'virtual:svg-icons-register'
import SvgIcon from '@/components/SvgIcon'
import elementIcons from '@/components/SvgIcon/svgicon'

import './permission' // permission control

import { useDict } from '@/utils/dict'
import { parseTime, resetForm, addDateRange, handleTree, selectDictLabel, selectDictLabels, initOptions, formatOptions } from '@/utils/base'

// 分页组件
import Pagination from '@/components/Pagination'
// 自定义表格工具组件
import RightToolbar from '@/components/RightToolbar'
// 图片上传组件
import ImageUpload from "@/components/ImageUpload"
// 图片预览组件
import ImagePreview from "@/components/ImagePreview"
// 自定义树选择组件
import YTreeSelect from '@/components/YTreeSelect'
// 字典标签组件
import DictTag from '@/components/DictTag'
// 文本编辑器组件
import BaseEditor from "@/components/BaseEditor"
// Markdown编辑器组件
import YMdEditor from "@/components/YMdEditor"
// 对话框组件
import YDialog from "@/components/YDialog"
// Form组件
import YForm from "@/components/YForm"
// 选择框组件
import YSelect from "@/components/YSelect"
// 按钮组件
import YRadio from "@/components/YRadio"
// 文件导入组件
import YImport from "@/components/YImport"
// 文件导出组件
import YExport from "@/components/YExport"
// 文件上传组件
import YUpload from "@/components/YUpload"
// 历史信息展示组件
import HistoryToolbar from "@/components/HistoryToolbar"

const app = createApp(App)

// 全局方法挂载
app.config.globalProperties.useDict = useDict
app.config.globalProperties.download = download
app.config.globalProperties.parseTime = parseTime
app.config.globalProperties.resetForm = resetForm
app.config.globalProperties.handleTree = handleTree
app.config.globalProperties.addDateRange = addDateRange
app.config.globalProperties.selectDictLabel = selectDictLabel
app.config.globalProperties.selectDictLabels = selectDictLabels
app.config.globalProperties.initOptions = initOptions
app.config.globalProperties.formatOptions = formatOptions

// 全局组件挂载
app.component('DictTag', DictTag)
app.component('Pagination', Pagination)
app.component('ImageUpload', ImageUpload)
app.component('ImagePreview', ImagePreview)
app.component('RightToolbar', RightToolbar)
app.component('BaseEditor', BaseEditor)
app.component('YMdEditor', YMdEditor)
app.component('YDialog', YDialog)
app.component('YForm', YForm)
app.component('YSelect', YSelect)
app.component('YTreeSelect', YTreeSelect)
app.component('YRadio', YRadio)
app.component('YImport', YImport)
app.component('YExport', YExport)
app.component('YUpload', YUpload)
app.component('HistoryToolbar', HistoryToolbar)

app.use(router)
app.use(store)
app.use(plugins)
app.use(elementIcons)
app.component('svg-icon', SvgIcon)

directive(app)

// 使用element-plus 并且设置全局的大小
app.use(ElementPlus, {
  locale: locale,
  // 支持 large、default、small
  size: Cookies.get('size') || 'default'
})

app.mount('#app')
