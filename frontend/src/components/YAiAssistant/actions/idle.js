/**
 * 发呆动作配置
 */
export const idleAction = {
  name: 'idle',
  duration: 2,
  animation: 'robot-idle',
  priority: 1,
  // 发呆动作不需要额外元素，保持默认姿势
  elements: [],
  bodyTransform: '',
};