/**
 * 后空翻动作配置
 */
export const backflipAction = {
  name: 'backflip',
  duration: 0.8,
  animation: 'robot-backflip',
  priority: 3, // 较高优先级，作为特殊动作
  // 后空翻不需要额外元素
  elements: [],
  // 后空翻时身体保持正常姿势，动画通过CSS实现
  bodyTransform: '',
};