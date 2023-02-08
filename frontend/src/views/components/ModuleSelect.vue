<template>
    <el-card>
        <template #header>
            <div>
                <y-select :clearable=false v-model="queryParams.product" placeholder="请选择产品名称" :options="
                    initProductOptions
                        ? proxy.initOptions(
                            defaultProduct.id,
                            defaultProduct.name
                        )
                        : []
                " :getOptions="listProduct" @change="changeProductOptions" />
            </div>
        </template>
        <div title="" class="tree-container">
            <!-- 树右键菜单 -->
            <context-menu :show="show" :offset="offset" @update:show="(update) => (show = update)">
                <div class="context-menu-item" @click="refreshTreeNodes">
                    <div>
                        <el-icon>
                            <Refresh />
                        </el-icon>
                        刷新数据
                    </div>
                </div>
                <div class="context-menu-item" @click="handleAddModule">
                    <div>
                        <el-icon>
                            <Plus />
                        </el-icon>新增模块
                    </div>
                </div>
            </context-menu>
            <!-- 模块树型菜单 -->
            <el-tree accordion node-key="id" ref="moduleRef" highlight-current :expand-on-click-node=false
                :empty-text="emptyText" :v-loading="loadingTree" :data="moduleOptions"
                :props="{ value: 'id', label: 'label', children: 'children' }" :filter-node-method="handleFilterNode"
                :default-expanded-keys="defaultExpandedKeys" @node-click="handleNodeClick"
                @node-contextmenu="handleContextMenu">
                <template #default="scope">
                    <div>
                        <!-- <svg-icon icon-class="module" /> -->
                        <el-icon>
                            <Folder />
                        </el-icon>
                        <span>{{ scope.data.label }}</span>
                    </div>
                </template>
            </el-tree>
        </div>
    </el-card>

    <!-- 添加或修改对话框 -->
    <au-mod v-model="open" :title="title" :addMethod="addModule" @submited="submited" @close="open = false">
    </au-mod>
</template>

<script setup name="TestCase">
import { listProduct } from "@/api/pms/product";
import { treeselect, addModule } from "@/api/pms/module";
import ContextMenu from "@/components/ContextMenu";
import AuMod from "@/views/pms/module/components/AuMod";

const emit = defineEmits(['handleQuery'])

const { proxy } = getCurrentInstance();
const show = ref(false);
const open = ref(false);
const title = ref("");
const pointerX = ref(0);
const pointerY = ref(0);
const loadingTree = ref(false);
const moduleOptions = ref([]);
const defaultProduct = ref();
const defaultExpandedKeys = ref([]);
const initProductOptions = ref(false);
const emptyText = ref("数据加载中，请稍后");

const data = reactive({
    queryParams: {
        product: undefined,
        module: undefined,
        page: 1,
        limit: 10,
    },
});

const { queryParams } = toRefs(data);

const offset = computed(() => {
    return {
        left: pointerX.value,
        top: pointerY.value,
    };
});

/** 获取选中的产品对象信息 */
function changeProductOptions(val) {
    queryParams.value.product = val;
    queryParams.value.module = undefined;
    refreshTreeNodes();
}

/** 查询部门下拉树结构 */
function initTreeNodes() {
    listProduct().then((res) => {
        if (res.data.length > 0) {
            defaultProduct.value = res.data[0];
            if (defaultProduct.value) {
                initProductOptions.value = true;
            }
            queryParams.value.product = defaultProduct.value.id;
            refreshTreeNodes();
        } else {
            proxy.$modal.msgWarning("未查询到产品信息");
        }
    }).catch((r) => {
        proxy.$modal.msgError("获取产品信息失败\n" + r);
    });
}

/** 刷新树节点 */
function refreshTreeNodes() {
    show.value = false;
    loadingTree.value = true;
    treeselect(queryParams.value).then((res) => {
        moduleOptions.value = res.data;
        loadingTree.value = false;
        emit('handleQuery', queryParams)
    });
}

/** 树节点单击事件 */
function handleNodeClick(e, d, n, t) {
    queryParams.value.module = d.data.id;
    emit('handleQuery', queryParams)
}

/** 通过条件过滤节点  */
function handleFilterNode(value, data) {
    if (!value) return true;
    return data.label.indexOf(value) !== -1;
}

/** 树节点右键事件 */
function handleContextMenu(e, d, n, t) {
    show.value = true;
    pointerX.value = e.x;
    pointerY.value = e.y;
}

/** 添加模块 */
function handleAddModule() {
    show.value = false;
    open.value = true;
    title.value = "添加模块";
}

/** 添加/修改对象后触发事件 */
function submited() {
    refreshTreeNodes();
}

initTreeNodes();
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
