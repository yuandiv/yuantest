// 主题预设已移除，保留空数组作为占位，避免破坏设置面板引用。
// 如需重新启用预设，可在下方按以下格式添加：
// {
//   name: 'presetName',
//   label: '显示名',
//   desc: '描述',
//   primaryColor: '#XXXXXX',
//   sidebarStyle: 'theme-dark' | 'theme-light',
//   headerStyle: 'light' | 'theme',
//   isDark: true | false,
//   cssVars: { '--sidebar-bg': '#XXX', ... },
// }
export const themePresets = []

export function getPresetByName(name) {
  return null
}
