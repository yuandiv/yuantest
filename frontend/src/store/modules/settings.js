import defaultSettings from '@/settings'
import { useDark, useToggle } from '@vueuse/core'
import { useDynamicTitle } from '@/utils/dynamicTitle'
import { getPresetByName } from '@/config/themePresets'
import { applyThemePreset, resetThemeVars, handleThemeStyle } from '@/utils/theme'

const isDark = useDark()
const toggleDark = useToggle(isDark)

const { sidebarStyle, headerStyle, showSettings, topNav, tagsView, tagsIcon, nickName, fixedHeader, sidebarLogo, dynamicTitle , footerVisible, footerContent } = defaultSettings

const storageSetting = JSON.parse(localStorage.getItem('layout-setting')) || ''

function syncSidebarVars(sidebarStyleVal, isDarkVal) {
  const root = document.documentElement
  if (isDarkVal) {
    root.style.setProperty('--sidebar-bg', '#141414')
    root.style.setProperty('--sidebar-text', '#ffffff')
    root.style.setProperty('--menu-hover', '#2d2d2d')
  } else if (sidebarStyleVal === 'theme-light') {
    root.style.setProperty('--sidebar-bg', '#ffffff')
    root.style.setProperty('--sidebar-text', '#303133')
    root.style.setProperty('--menu-hover', '#f0f1f5')
  } else {
    root.style.setProperty('--sidebar-bg', '#304156')
    root.style.setProperty('--sidebar-text', '#bfcbd9')
    root.style.setProperty('--menu-hover', '#263445')
  }
}

const useSettingsStore = defineStore(
  'settings',
  {
    state: () => ({
      title: '',
      showSettings: showSettings,
      primaryColor: storageSetting.primaryColor || '#409EFF',
      headerStyle: storageSetting.headerStyle || headerStyle,
      sidebarStyle: storageSetting.sidebarStyle || sidebarStyle,
      topNav: storageSetting.topNav === undefined ? topNav : storageSetting.topNav,
      tagsView: storageSetting.tagsView === undefined ? tagsView : storageSetting.tagsView,
      tagsIcon: storageSetting.tagsIcon === undefined ? tagsIcon : storageSetting.tagsIcon,
      nickName: storageSetting.nickName === undefined ? nickName : storageSetting.nickName,
      fixedHeader: storageSetting.fixedHeader === undefined ? fixedHeader : storageSetting.fixedHeader,
      sidebarLogo: storageSetting.sidebarLogo === undefined ? sidebarLogo : storageSetting.sidebarLogo,
      dynamicTitle: storageSetting.dynamicTitle === undefined ? dynamicTitle : storageSetting.dynamicTitle,
      footerVisible: storageSetting.footerVisible === undefined ? footerVisible : storageSetting.footerVisible,
      footerContent: footerContent,
      isDark: isDark.value,
      themePreset: storageSetting.themePreset || 'default'
    }),
    actions: {
      changeSetting(data) {
        const { key, value } = data
        if (this.hasOwnProperty(key)) {
          this[key] = value
        }
      },
      setTitle(title) {
        this.title = title
        useDynamicTitle()
      },
      toggleTheme() {
        this.isDark = !this.isDark
        toggleDark()
        if (this.themePreset === 'default' || this.themePreset === 'custom') {
          syncSidebarVars(this.sidebarStyle, this.isDark)
        }
      },
      applyPreset(presetName) {
        if (presetName === 'default') {
          resetThemeVars()
          this.primaryColor = '#409EFF'
          this.sidebarStyle = sidebarStyle
          this.headerStyle = headerStyle
          this.isDark = false
          if (isDark.value) {
            toggleDark()
          }
          handleThemeStyle('#409EFF')
          syncSidebarVars(this.sidebarStyle, this.isDark)
          this.themePreset = 'default'
          return
        }
        const preset = getPresetByName(presetName)
        if (!preset) return
        if (preset.isDark !== isDark.value) {
          toggleDark()
        }
        this.isDark = preset.isDark
        this.primaryColor = preset.primaryColor
        this.sidebarStyle = preset.sidebarStyle
        this.headerStyle = preset.headerStyle
        this.themePreset = presetName
        applyThemePreset(preset)
      },
      syncSidebarVars() {
        if (this.themePreset === 'default' || this.themePreset === 'custom') {
          syncSidebarVars(this.sidebarStyle, this.isDark)
        }
      }
    }
  })

export default useSettingsStore
