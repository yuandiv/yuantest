<template>
  <el-row :gutter="20">
    <!-- 模块搜索 -->
    <el-col :span="6" :xs="24">
      <div>
        <el-input
          v-model="nodeName"
          placeholder="请输入过滤条件"
          clearable
          prefix-icon="Search"
        />
      </div>
      <div>
        <el-tree
          class="tree-border"
          :data="treeOptions"
          :props="{ label: 'name', children: 'children' }"
          :expand-on-click-node="false"
          :filter-node-method="filterNode"
          ref="caseRef"
          node-key="id"
          highlight-current
          default-expand-all
          empty-text="加载中，请稍候"
          @node-click="handleNodeClick"
        >
          <!-- 添加自定义节点内容 -->
          <template #default="{ node, data }">
            <svg-icon :icon-class="getNodeIconClass(data)" />
            <span class="el-tree-node__label">{{ node.label }}</span>
          </template>
        </el-tree>
      </div>
    </el-col>
    <el-col :span="18" :xs="24">
      <div v-if="nodeType === 'Bug'">
        <el-card>
          <div class="card-header">
            <h4>
              <strong>基本信息</strong>
            </h4>
          </div>
          <div class="card-body">
            <el-descriptions :column="2" border>
              <el-descriptions-item label="缺陷编号">{{
                form.number
              }}</el-descriptions-item>
              <el-descriptions-item label="缺陷名称">{{
                form.name
              }}</el-descriptions-item>
              <el-descriptions-item label="所属产品">
                <router-link
                  v-if="form.product"
                  :to="'/pms/product-info/index/' + form.product.value"
                  class="link-type"
                >
                  <span>{{ form.product.label }}</span>
                </router-link>
              </el-descriptions-item>
              <el-descriptions-item label="所属模块">
                <router-link
                  v-if="form.module"
                  :to="'/pms/module-info/index/' + form.module.value"
                  class="link-type"
                >
                  <span>{{ form.module.label }}</span>
                </router-link>
              </el-descriptions-item>
              <el-descriptions-item label="影响版本">
                <router-link
                  v-if="form.version"
                  :to="'/pms/version-info/index/' + form.version.value"
                  class="link-type"
                >
                  <span>{{ form.version.label }}</span>
                </router-link>
              </el-descriptions-item>
              <el-descriptions-item label="负责人">{{
                form.owner_name
              }}</el-descriptions-item>
              <el-descriptions-item label="缺陷类型">
                <y-dict-tag :options="tms_bug_type" :value="form.type" />
              </el-descriptions-item>
              <el-descriptions-item label="严重性">
                <y-dict-tag
                  :options="sys_gravity_level"
                  :value="form.gravity"
                />
              </el-descriptions-item>
              <el-descriptions-item label="创建人">{{
                form.creator_name
              }}</el-descriptions-item>
              <el-descriptions-item label="创建时间">{{
                form.create_time
              }}</el-descriptions-item>
              <el-descriptions-item label="修改人">{{
                form.modifier_name
              }}</el-descriptions-item>
              <el-descriptions-item label="修改时间">{{
                form.update_time
              }}</el-descriptions-item>
              <el-descriptions-item label="优先级">
                <y-dict-tag
                  :options="sys_priority_level"
                  :value="form.priority"
                />
              </el-descriptions-item>
              <el-descriptions-item label="状态">
                <y-dict-tag :options="tms_bug_status" :value="form.status" />
              </el-descriptions-item>
            </el-descriptions>
          </div>
        </el-card>
        <br />
        <el-card>
          <div class="card-header">
            <h4>
              <strong>缺陷描述</strong>
            </h4>
          </div>
          <div class="card-body">
            <div v-html="form.description"></div>
          </div>
        </el-card>
        <br />
        <el-card>
          <div class="card-header">
            <h4>
              <strong>关联信息</strong>
            </h4>
          </div>
          <div class="card-body">
            <el-descriptions direction="vertical" :column="1" border>
              <el-descriptions-item label="关联用例">
                <router-link
                  v-for="(item, index) in form.tcs"
                  :to="'/tms/testcase-info/index/' + item.value"
                  class="link-type"
                >
                  <span>{{ index + 1 }}.{{ item.label }}</span>
                  <br />
                </router-link>
              </el-descriptions-item>
              <el-descriptions-item label="关联需求" :span="2">
                <router-link
                  v-for="(item, index) in form.reqs"
                  :to="'/tms/bug-info/index/' + item.value"
                  class="link-type"
                >
                  <span>{{ index + 1 }}.{{ item.name }}</span>
                  <br />
                </router-link>
              </el-descriptions-item>
            </el-descriptions>
          </div>
        </el-card>
      </div>
      <div v-else>
        <el-card>
          <div class="card-header">
            <h4>
              <strong>基本信息</strong>
            </h4>
          </div>
          <div class="card-body">
            <el-descriptions :column="2" border>
              <el-descriptions-item label="模块编号">{{
                form.number
              }}</el-descriptions-item>
              <el-descriptions-item label="模块名称">{{
                form.name
              }}</el-descriptions-item>
              <el-descriptions-item label="所属产品">
                <router-link
                  v-if="form.product"
                  :to="'/pms/product-info/index/' + form.product.value"
                  class="link-type"
                >
                  <span>{{ form.product.label }}</span>
                </router-link>
              </el-descriptions-item>
              <el-descriptions-item label="父模块">
                <router-link
                  v-if="form.parent"
                  :to="'/pms/module-info/index/' + form.parent.value"
                  class="link-type"
                >
                  <span>{{ form.parent.label }}</span>
                </router-link>
              </el-descriptions-item>
              <el-descriptions-item label="创建人">{{
                form.creator_name
              }}</el-descriptions-item>
              <el-descriptions-item label="创建时间">{{
                form.create_time
              }}</el-descriptions-item>
              <el-descriptions-item label="状态">
                <y-dict-tag
                  :options="sys_enable_disable"
                  :value="form.status"
                />
              </el-descriptions-item>
            </el-descriptions>
          </div>
        </el-card>
        <br />
        <bugs-card ref="bugsCardRef" :module="module"></bugs-card>
      </div>
      <br />
      <el-card>
        <div class="card-header">
          <h4>
            <strong>备注信息</strong>
          </h4>
        </div>
        <div class="card-body">
          {{ form.remark }}
        </div>
      </el-card>
    </el-col>
  </el-row>
</template>

<script setup>
import { getModule, treeselect } from "@/api/pms/module";
import { getBug } from "@/api/tms/bug";
import BugsCard from "@/views/tms/bug/components/BugsCard";

const route = useRoute();
const { proxy } = getCurrentInstance();

const {
  sys_enable_disable,
  sys_gravity_level,
  tms_bug_type,
  tms_bug_status,
  sys_priority_level,
} = proxy.useDict(
  "sys_enable_disable",
  "sys_gravity_level",
  "tms_bug_type",
  "tms_bug_status",
  "sys_priority_level"
);

const form = ref({});
const nodeName = ref("");
const nodeType = ref("Module");
const treeOptions = ref([]);
const module = ref(undefined);

/** 通过条件过滤节点 */
const filterNode = (value, data) => !value || data.name.includes(value);

/** 根据名称筛选模块树 */
watch(nodeName, (val) => {
  proxy.$refs.caseRef.filter(val);
});

/** 查询模块下拉树结构 */
async function getBugTreeNode() {
  try {
    const response = await treeselect({
      product: route.params.id,
      showbug: true,
    });
    treeOptions.value = response.data;
    if (treeOptions.value.length > 0) {
      handleNodeClick(treeOptions.value[0]);
    }
  } catch (error) {
    console.error("Failed to fetch tree node:", error);
  }
}

/** 节点单击事件 */
async function handleNodeClick(data) {
  nodeType.value = data.type;
  try {
    const res =
      data.type === "Bug" ? await getBug(data.id) : await getModule(data.id);
    form.value = res.data;
    if (data.type === "Module") {
      module.value = data.id;
    }
  } catch (error) {
    console.error(`Failed to fetch ${data.type}:`, error);
  }
}

function getNodeIconClass(data) {
  return data.type === "Bug" ? "bug" : "folder";
}

onMounted(getBugTreeNode);
</script>
