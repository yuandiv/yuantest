<template>
    <el-card>
        <el-input v-model="filterText" placeholder="搜索" clearable prefix-icon="Search" style="margin-bottom: 20px;" />
        <div class="tree-container">
            <!-- 模块树型菜单 -->
            <el-tree accordion node-key="id" ref="folderRef" highlight-current :expand-on-click-node=false
                :empty-text="emptyText" v-loading="loading" :data="treeOptions"
                :props="{ value: 'id', label: 'name', children: 'children' }" :filter-node-method="filterNode"
                default-expand-all @node-click="handleNodeClick" @node-contextmenu="openContextMenu">
                <template #default="scope">
                    <div>
                        <el-icon>
                            <Folder />
                        </el-icon>
                        <span>{{ scope.data.name }}</span>
                    </div>
                </template>
            </el-tree>
            <!-- 树右键菜单 -->
            <y-context-menu :show="show" :offset="offset" @update:show="(update) => (show = update)">
                <div class="context-menu-item">
                    <div @click="refreshTreeNodes">
                        <el-icon>
                            <Refresh />
                        </el-icon>
                        刷 新
                    </div>
                    <div @click="AddInterface">
                        <el-icon>
                            <Plus />
                        </el-icon>新增接口
                    </div>
                    <div @click="AddFolder">
                        <el-icon>
                            <Plus />
                        </el-icon>新增文件夹
                    </div>
                </div>
            </y-context-menu>
        </div>
    </el-card>

    <!-- 添加或修改对话框 -->
    <au-interface v-model="openAuInterface" :mode="mode" :title="title" :parentData="parentData" :getMethod="getInterface"
        :addMethod="addInterface" :updateMethod="updateInterface" @submited="submited" @close="openAuInterface = false">
    </au-interface>

    <au-folder v-model="openAuFolder" :mode="mode" :title="title" :parentData="parentData" :getMethod="getInterface"
        :addMethod="addInterface" :updateMethod="updateInterface" @submited="submited" @close="openAuFolder = false">
    </au-folder>
</template>

<script setup name="FolderTree">
import AuInterface from "./AuInterface";
import YContextMenu from "@/components/YContextMenu";
import AuFolder from "@/views/components/AuFolder";

import {
    listInterface,
    getInterface,
    delInterface,
    addInterface,
    updateInterface,
} from "@/api/sms/interface";

const { proxy } = getCurrentInstance();
const emit = defineEmits(['handleQuery'])
const show = ref(false);
const openAuInterface = ref(false);
const openAuFolder = ref(false);
const title = ref("");
const pointerX = ref(0);
const pointerY = ref(0);
const loading = ref(false);
const treeOptions = ref([]);
const emptyText = ref("数据加载中，请稍后");
const parentData = ref();
const parentNode = ref();
const mode = ref('X');
const filterText = ref('')

const data = reactive({
    queryParams: {
        parent: null,
    },
});

const { queryParams } = toRefs(data);

const offset = computed(() => {
    return {
        left: pointerX.value,
        top: pointerY.value,
    };
});

/** 刷新树节点 */
function refreshTreeNodes() {
    treeOptions.value = []
    closeContextMenu()
    loading.value = true;
    listInterface({ mode: 'W' }).then((response) => {
        const root = { id: null, name: "主类目", children: [] };
        root.children = proxy.handleTree(response.data, "id");
        treeOptions.value.push(root);
        loading.value = false;
    });
}

/** 打开树节点右键菜单 */
function openContextMenu(e, d, n, t) {
    show.value = true;
    parentData.value = d
    parentNode.value = n
    pointerX.value = e.x;
    pointerY.value = e.y;
}

/** 关闭树节点右键菜单 */
function closeContextMenu() {
    show.value = false;
}

/** 树节点单击事件 */
function handleNodeClick(e, d, n, t) {
    queryParams.value.parent = d.data.id;
    emit('handleQuery', queryParams)
}

/** 通过条件过滤节点  */
function filterNode(value, data) {
    if (!value) return true;
    return data.name.indexOf(value) !== -1;
}

watch(filterText, (val) => {
    proxy.$refs.folderRef.filter(val)
})

/** 添加协议 */
function AddInterface() {
    mode.value = 'X'
    openAuInterface.value = true;
    title.value = "添加接口";
}

/** 添加文件夹 */
function AddFolder() {
    mode.value = 'W'
    openAuFolder.value = true;
    title.value = "添加文件夹";
}

/** 添加/修改对象后触发事件 */
function submited() {
    refreshTreeNodes();
}

refreshTreeNodes();
</script>

<style lang="scss" scoped>
.context-menu-item {
    display: block;
    line-height: 34px;
    text-align: center;
}

.context-menu-item:not(:last-child) {
    border-bottom: 1px solid rgba(0, 0, 0, 0.1);
}

.context-menu-item :hover {
    cursor: pointer;
    background: #66b1ff;
    border-color: #66b1ff;
    color: #fff;
}

.tree-container {
    height: 500px;
    overflow-y: auto;
    overflow-x: auto;
}
</style>
