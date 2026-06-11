/**
 * 机器人动作配置系统
 * 提供可扩展的动作注册和管理功能
 */

import { idleAction } from './idle';
import { skateboardAction } from './skateboard';
import { jumpRopeAction } from './jumpRope';
import { runningAction } from './running';
import { readingAction } from './reading';
import { backflipAction } from './backflip';

/**
 * 动作配置接口
 * @typedef {Object} ActionConfig
 * @property {string} name - 动作名称
 * @property {number} duration - 动画持续时间（秒）
 * @property {Array<string>} [elements] - 需要添加的SVG元素（HTML字符串）
 * @property {string} [bodyTransform] - 身体部位的位置调整
 * @property {string} animation - CSS动画名称
 * @property {number} [priority] - 优先级（可选）
 */

/**
 * 动作注册系统
 */
class ActionRegistry {
  constructor() {
    this.actions = new Map();
  }

  /**
   * 注册动作
   * @param {ActionConfig} action - 动作配置
   */
  register(action) {
    if (!action.name || !action.animation) {
      console.warn('Invalid action config:', action);
      return;
    }
    this.actions.set(action.name, action);
  }

  /**
   * 获取所有动作
   * @returns {ActionConfig[]}
   */
  getAll() {
    return Array.from(this.actions.values());
  }

  /**
   * 获取指定动作
   * @param {string} name - 动作名称
   * @returns {ActionConfig|undefined}
   */
  get(name) {
    return this.actions.get(name);
  }

  /**
   * 随机选择一个动作
   * @returns {ActionConfig}
   */
  getRandom() {
    const actions = this.getAll();
    if (actions.length === 0) {
      return null;
    }
    return actions[Math.floor(Math.random() * actions.length)];
  }
}

// 创建全局动作注册实例
const registry = new ActionRegistry();

// 注册所有动作
registry.register(idleAction);
registry.register(skateboardAction);
registry.register(jumpRopeAction);
registry.register(runningAction);
registry.register(readingAction);
registry.register(backflipAction);

/**
 * 使用机器人动作的 composable
 * @returns {Object}
 */
export function useRobotActions() {
  return {
    /**
     * 获取所有动作列表
     * @returns {ActionConfig[]}
     */
    getAllActions: () => registry.getAll(),

    /**
     * 获取指定动作配置
     * @param {string} name - 动作名称
     * @returns {ActionConfig|undefined}
     */
    getActionConfig: (name) => registry.get(name),

    /**
     * 随机获取一个动作
     * @returns {ActionConfig}
     */
    getRandomAction: () => registry.getRandom(),

    /**
     * 注册新动作（用于扩展）
     * @param {ActionConfig} action - 动作配置
     */
    registerAction: (action) => registry.register(action),
  };
}

// 导出注册实例（用于直接访问）
export { registry };