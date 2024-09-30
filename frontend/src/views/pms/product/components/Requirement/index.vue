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
          ref="requirementRef"
          class="tree-border"
          :data="treeOptions"
          :props="{ label: 'name', children: 'children' }"
          :expand-on-click-node="false"
          :filter-node-method="filterNode"
          node-key="id"
          highlight-current
          default-expand-all
          empty-text="加载中，请稍候"
          @node-click="handleNodeClick"
        >
          <!-- 添加自定义节点内容 -->
          <template #default="{ node, data }">
            <svg-icon icon-class="requirement" />
            <span class="el-tree-node__label">{{ node.label }}</span>
          </template>
        </el-tree>
      </div>
    </el-col>
    <el-col :span="18" :xs="24">
      <div>
        <el-card>
          <div class="card-header">
            <h4>
              <strong>基本信息</strong>
            </h4>
          </div>
          <div class="card-body">
            <el-descriptions :column="2" border>
              <el-descriptions-item label="需求名称">
                <router-link
                  :to="'/pms/requirement-info/index/' + form.id"
                  class="link-type"
                >
                  <span>{{ form.name }}</span>
                </router-link>
              </el-descriptions-item>
              <el-descriptions-item label="所属产品">
                <router-link
                  v-if="form.product"
                  :to="'/pms/product-info/index/' + form.product.value"
                  class="link-type"
                >
                  <span>{{ form.product.label }}</span>
                </router-link>
              </el-descriptions-item>
              <el-descriptions-item label="父需求">
                <router-link
                  v-if="form.parent"
                  :to="'/pms/requirement-info/index/' + form.parent.value"
                  class="link-type"
                >
                  <span>{{ form.parent.label }}</span>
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

              <el-descriptions-item label="需求来源">
                <y-dict-tag :options="pms_req_origin" :value="form.origin" />
              </el-descriptions-item>
              <el-descriptions-item label="需求分类">
                <y-dict-tag
                  :options="pms_req_classify"
                  :value="form.classify"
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
              <el-descriptions-item label="负责人">{{
                form.owner_name
              }}</el-descriptions-item>
              <el-descriptions-item label="状态">
                <y-dict-tag :options="pms_req_status" :value="form.status" />
              </el-descriptions-item>
            </el-descriptions>
          </div>
        </el-card>
        <br />
        <el-card>
          <div class="card-header">
            <h4>
              <strong>需求描述</strong>
            </h4>
          </div>
          <div class="card-body">
            <div v-html="form.desc"></div>
          </div>
        </el-card>
        <br />
        <el-card>
          <div class="card-header">
            <h4>
              <strong>验收标准</strong>
            </h4>
          </div>
          <div class="card-body">
            <div v-html="form.criteria"></div>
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
                  v-for="(item, index) in form.testcase_set"
                  :to="'/tms/testcase-info/index/' + item.value"
                  class="link-type"
                >
                  <span>{{ index + 1 }}.{{ item.label }}</span>
                  <br />
                </router-link>
              </el-descriptions-item>
              <el-descriptions-item label="关联缺陷" :span="2">
                <router-link
                  v-for="(item, index) in form.bugs"
                  :to="'/tms/bug-info/index/' + item.id"
                  class="link-type"
                >
                  <span>{{ index + 1 }}.{{ item.number }}</span>
                  <br />
                </router-link>
              </el-descriptions-item>
            </el-descriptions>
          </div>
        </el-card>
      </div>
      <br />
      <el-card>
        <div class="card-header">
          <h4>
            <strong>备注信息</strong>
          </h4>
        </div>
        <div class="card-body">
          <div v-html="form.remark"></div>
        </div>
      </el-card>
    </el-col>
  </el-row>
</template>

<script setup>
import { getRequirement, treeselect } from "@/api/pms/requirement";

const route = useRoute();
const { proxy } = getCurrentInstance();

const { pms_req_status, pms_req_origin, pms_req_classify, sys_priority_level } =
  proxy.useDict(
    "pms_req_status",
    "pms_req_origin",
    "pms_req_classify",
    "sys_priority_level"
  );

const form = ref({});
const nodeName = ref("");
const nodeType = ref("Module");
const treeOptions = ref([]);

/** 通过条件过滤节点 */
const filterNode = (value, data) => !value || data.name.includes(value);

/** 根据名称筛选模块树 */
watch(nodeName, (val) => {
  proxy.$refs.requirementRef.filter(val);
});

/** 查询模块下拉树结构 */
async function getRequirementTreeNode() {
  try {
    const response = await treeselect({
      product: route.params.id,
    });
    treeOptions.value = response.data;
    if (treeOptions.value.length > 0) {
      handleNodeClick(treeOptions.value[0]); // 默认选择第一个节点
    }
  } catch (error) {
    console.error("Failed to fetch tree node:", error);
  }
}

/** 节点单击事件 */
async function handleNodeClick(data) {
  nodeType.value = data.type;
  try {
    const response = await getRequirement(data.id);
    form.value = response.data;
  } catch (error) {
    console.error(`Failed to fetch ${data.type}:`, error);
  }
}

onMounted(getRequirementTreeNode);
</script>
