<template>
  <div ref="containerRef" class="y-flow-chart" :style="{ height: height }"></div>
</template>

<script setup>
import LogicFlow from "@logicflow/core";
import "@logicflow/core/lib/style/index.css";
import FlowNode from "./FlowNode.js";

const props = defineProps({
  flowData: { type: Object, required: true },
  currentStatus: { type: String, required: true },
  height: { type: String, default: "280px" },
  transitions: { type: Array, default: () => [] },
  passedNodes: { type: Array, default: () => [] },
});

const emit = defineEmits(["node-click"]);

const containerRef = ref();
let lfInstance = null;

const reachableTargets = computed(() => {
  return props.transitions.filter((t) => t.reachable).map((t) => t.target);
});

const permittedTargets = computed(() => {
  return props.transitions
    .filter((t) => t.reachable && t.has_permission)
    .map((t) => t.target);
});

const forbiddenTargets = computed(() => {
  return props.transitions
    .filter((t) => t.reachable && !t.has_permission)
    .map((t) => t.target);
});

function buildFlowData() {
  const nodes = props.flowData.nodes.map((node) => {
    const nodeState = getNodeState(node.id);
    return {
      ...node,
      properties: {
        ...node.properties,
        nodeState,
      },
    };
  });

  const edges = props.flowData.edges.map((edge) => {
    const isPassed =
      props.passedNodes.includes(edge.sourceNodeId) &&
      props.passedNodes.includes(edge.targetNodeId);
    const isReachable =
      reachableTargets.value.includes(edge.targetNodeId) &&
      edge.sourceNodeId === props.currentStatus;
    return {
      ...edge,
      properties: {
        isPassed,
        isReachable,
      },
      style: {
        strokeDasharray: isPassed ? "" : isReachable ? "6 3" : "4 4",
        stroke: isPassed
          ? "#409eff"
          : isReachable
          ? "#67c23a"
          : "#c0c4cc",
      },
    };
  });

  return { nodes, edges };
}

function getNodeState(nodeId) {
  if (nodeId === props.currentStatus) return "active";
  if (permittedTargets.value.includes(nodeId)) return "reachable";
  if (forbiddenTargets.value.includes(nodeId)) return "forbidden";
  if (props.passedNodes.includes(nodeId)) return "passed";
  return "unreachable";
}

function updateNodeStates() {
  if (!lfInstance) return;
  const graphData = lfInstance.getGraphData();
  if (!graphData || !graphData.nodes) return;

  graphData.nodes.forEach((node) => {
    const nodeState = getNodeState(node.id);
    lfInstance.setProperties(node.id, { nodeState });
  });

  graphData.edges &&
    graphData.edges.forEach((edge) => {
      const isPassed =
        props.passedNodes.includes(edge.sourceNodeId) &&
        props.passedNodes.includes(edge.targetNodeId);
      const isReachable =
        reachableTargets.value.includes(edge.targetNodeId) &&
        edge.sourceNodeId === props.currentStatus;
      lfInstance.setProperties(edge.id, { isPassed, isReachable });
      lfInstance.updateEdgeStyleById &&
        lfInstance.updateEdgeStyleById(edge.id, {
          strokeDasharray: isPassed ? "" : isReachable ? "6 3" : "4 4",
          stroke: isPassed
            ? "#409eff"
            : isReachable
            ? "#67c23a"
            : "#c0c4cc",
        });
    });
}

function initLogicFlow() {
  if (!containerRef.value) return;

  lfInstance = new LogicFlow({
    container: containerRef.value,
    isSilentMode: true,
    stopScrollGraph: true,
    stopZoomGraph: true,
    background: {
      backgroundColor: "#fafafa",
    },
    grid: false,
    edgeTextDraggable: false,
    nodeTextDraggable: false,
    animation: false,
  });

  lfInstance.register(FlowNode);

  const data = buildFlowData();
  lfInstance.render(data);

  lfInstance.on("node:click", ({ data: nodeData }) => {
    if (permittedTargets.value.includes(nodeData.id)) {
      const transition = props.transitions.find(
        (t) => t.target === nodeData.id
      );
      if (transition) {
        emit("node-click", transition);
      }
    }
  });

  lfInstance.on("node:mouseenter", ({ data: nodeData }) => {
    if (forbiddenTargets.value.includes(nodeData.id)) {
      containerRef.value.style.cursor = "not-allowed";
    } else if (permittedTargets.value.includes(nodeData.id)) {
      containerRef.value.style.cursor = "pointer";
    }
  });

  lfInstance.on("node:mouseleave", () => {
    containerRef.value.style.cursor = "default";
  });

  nextTick(() => {
    lfInstance.fitView(20);
  });
}

watch(
  () => [props.currentStatus, props.transitions, props.passedNodes],
  () => {
    updateNodeStates();
  },
  { deep: true }
);

onMounted(() => {
  initLogicFlow();
});

onBeforeUnmount(() => {
  if (lfInstance) {
    lfInstance.destroy();
    lfInstance = null;
  }
});

defineExpose({ updateNodeStates });
</script>

<style scoped>
.y-flow-chart {
  width: 100%;
  background: #fafafa;
  border-radius: 4px;
}
</style>
