import { RectNode, RectNodeModel } from "@logicflow/core";

const STATUS_COLORS = {
  warning: { fill: "#fdf6ec", stroke: "#e6a23c", text: "#e6a23c" },
  primary: { fill: "#ecf5ff", stroke: "#409eff", text: "#409eff" },
  success: { fill: "#f0f9eb", stroke: "#67c23a", text: "#67c23a" },
  info: { fill: "#f4f4f5", stroke: "#909399", text: "#909399" },
  danger: { fill: "#fef0f0", stroke: "#f56c6c", text: "#f56c6c" },
};

const UNREACHABLE_COLOR = { fill: "#f5f7fa", stroke: "#c0c4cc", text: "#c0c4cc" };

class FlowNodeModel extends RectNodeModel {
  initNodeData(data) {
    super.initNodeData(data);
    this.width = 100;
    this.height = 40;
    this.radius = 8;
  }

  getNodeStyle() {
    const style = super.getNodeStyle();
    const { nodeState, tagType } = this.properties;
    const colors = nodeState === "unreachable" ? UNREACHABLE_COLOR : (STATUS_COLORS[tagType] || STATUS_COLORS.info);

    style.fill = colors.fill;
    style.stroke = colors.stroke;
    style.strokeWidth = 2;

    if (nodeState === "active") {
      style.strokeWidth = 3;
      style.strokeDasharray = "";
      style.shadowColor = colors.stroke;
      style.shadowBlur = 10;
      style.shadowOffsetX = 0;
      style.shadowOffsetY = 0;
    } else if (nodeState === "reachable") {
      style.strokeDasharray = "6 3";
    } else if (nodeState === "forbidden") {
      style.strokeDasharray = "6 3";
      style.fill = colors.fill;
      style.stroke = "#c0c4cc";
    } else if (nodeState === "unreachable") {
      style.fillOpacity = 0.5;
      style.strokeDasharray = "";
    } else {
      style.strokeDasharray = "";
    }

    return style;
  }

  getTextStyle() {
    const style = super.getTextStyle();
    const { nodeState, tagType } = this.properties;
    const colors = nodeState === "unreachable" ? UNREACHABLE_COLOR : (STATUS_COLORS[tagType] || STATUS_COLORS.info);
    style.color = colors.text;
    style.fontSize = 13;
    style.fontWeight = nodeState === "active" ? "bold" : "normal";
    return style;
  }

  getAnchorStyle() {
    return {
      stroke: "#409eff",
      fill: "#fff",
      r: 3,
      hover: {
        fill: "#409eff",
        fillOpacity: 0.5,
        stroke: "#409eff",
      },
    };
  }
}

class FlowNodeView extends RectNode {}

export default {
  type: "flow-node",
  model: FlowNodeModel,
  view: FlowNodeView,
};
