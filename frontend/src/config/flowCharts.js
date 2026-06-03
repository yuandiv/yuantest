export const requirementFlowConfig = {
  flowData: {
    nodes: [
      { id: "draft", type: "flow-node", x: 100, y: 140, text: "草稿", properties: { status: "draft", tagType: "warning" } },
      { id: "reviewing", type: "flow-node", x: 300, y: 60, text: "评审中", properties: { status: "reviewing", tagType: "primary" } },
      { id: "activated", type: "flow-node", x: 500, y: 140, text: "已激活", properties: { status: "activated", tagType: "success" } },
      { id: "closed", type: "flow-node", x: 300, y: 220, text: "已关闭", properties: { status: "closed", tagType: "info" } },
    ],
    edges: [
      { id: "e_draft_reviewing", type: "polyline", sourceNodeId: "draft", targetNodeId: "reviewing", text: "提交评审" },
      { id: "e_reviewing_activated", type: "polyline", sourceNodeId: "reviewing", targetNodeId: "activated", text: "确认通过" },
      { id: "e_reviewing_draft", type: "polyline", sourceNodeId: "reviewing", targetNodeId: "draft", text: "有待明确" },
      { id: "e_reviewing_closed", type: "polyline", sourceNodeId: "reviewing", targetNodeId: "closed", text: "拒绝" },
      { id: "e_activated_reviewing", type: "polyline", sourceNodeId: "activated", targetNodeId: "reviewing", text: "变更" },
      { id: "e_activated_closed", type: "polyline", sourceNodeId: "activated", targetNodeId: "closed", text: "关闭" },
      { id: "e_closed_draft", type: "polyline", sourceNodeId: "closed", targetNodeId: "draft", text: "激活" },
    ],
  },
};

export const bugFlowConfig = {
  flowData: {
    nodes: [
      { id: "new", type: "flow-node", x: 80, y: 120, text: "新建", properties: { status: "new", tagType: "primary" } },
      { id: "activated", type: "flow-node", x: 260, y: 120, text: "已激活", properties: { status: "activated", tagType: "success" } },
      { id: "resolved", type: "flow-node", x: 460, y: 120, text: "已解决", properties: { status: "resolved", tagType: "warning" } },
      { id: "closed", type: "flow-node", x: 660, y: 60, text: "已关闭", properties: { status: "closed", tagType: "info" } },
      { id: "reactivated", type: "flow-node", x: 660, y: 180, text: "重新激活", properties: { status: "reactivated", tagType: "success" } },
      { id: "pending", type: "flow-node", x: 460, y: 240, text: "已挂起", properties: { status: "pending", tagType: "danger" } },
    ],
    edges: [
      { id: "e_new_activated", type: "polyline", sourceNodeId: "new", targetNodeId: "activated", text: "激活" },
      { id: "e_activated_resolved", type: "polyline", sourceNodeId: "activated", targetNodeId: "resolved", text: "解决" },
      { id: "e_resolved_closed", type: "polyline", sourceNodeId: "resolved", targetNodeId: "closed", text: "验证通过" },
      { id: "e_resolved_reactivated", type: "polyline", sourceNodeId: "resolved", targetNodeId: "reactivated", text: "验证不通过" },
      { id: "e_resolved_pending", type: "polyline", sourceNodeId: "resolved", targetNodeId: "pending", text: "挂起" },
      { id: "e_pending_activated", type: "polyline", sourceNodeId: "pending", targetNodeId: "activated", text: { x: 260, y: 200, value: "激活" } },
      { id: "e_reactivated_resolved", type: "polyline", sourceNodeId: "reactivated", targetNodeId: "resolved", text: "解决" },
      { id: "e_closed_activated", type: "polyline", sourceNodeId: "closed", targetNodeId: "activated", text: { x: 360, y: 40, value: "激活" } },
    ],
  },
};

export function getPassedNodes(operateHistory) {
  if (!operateHistory || !operateHistory.length) return [];
  const statusMap = {
    CREATE: ["draft"],
    REVIEW: ["reviewing", "activated"],
    CHANGE: ["reviewing"],
    CLOSE: ["closed"],
    ACTIVE: ["draft"],
    ACTIVATE: ["activated"],
    RESOLVE: ["resolved"],
    VERIFY: ["closed", "reactivated"],
    SUSPEND: ["pending"],
  };
  const passedSet = new Set();
  for (const op of operateHistory) {
    const statuses = statusMap[op.operation] || [];
    statuses.forEach((s) => passedSet.add(s));
  }
  return Array.from(passedSet);
}
