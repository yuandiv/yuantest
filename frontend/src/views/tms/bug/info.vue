<template>
  <div>
    <div :loading="loading" class="app-container">
      <!--对象操作-->
      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button type="primary" plain icon="Back" @click="handleBack">
            返回
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="primary"
            plain
            icon="ChatLineSquare"
            @click="handleComment"
            v-hasPermi="['tms:bug:comment']"
            >评论
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="warning"
            plain
            icon="Edit"
            @click="handleEdit"
            v-hasPermi="['tms:bug:edit']"
            >修改
          </el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="danger"
            plain
            icon="Delete"
            @click="handleDelete"
            v-hasPermi="['tms:bug:delete']"
            >删除
          </el-button>
        </el-col>
        <y-history-toolbar
          :prefix="form.prefix"
          :historys="historys"
          :command="handleCommand"
        />
      </el-row>

      <!-- 信息展示 -->
      <el-row :gutter="10">
        <!-- 左侧详情展示 -->
        <el-col :lg="16" :xs="24">
          <el-card>
            <div class="card-header">
              <h4><strong>缺陷描述</strong></h4>
            </div>
            <div class="card-body">
              <div class="editor-content" v-html="form.description"></div>
            </div>
          </el-card>
          <br />
          <el-card>
            <div class="card-header">
              <h4><strong>备注信息</strong></h4>
            </div>
            <div class="card-body">
              <div v-html="form.remark"></div>
            </div>
          </el-card>
          <br />
          <el-card>
            <div class="card-header">
              <h4><strong>评论信息</strong></h4>
            </div>
            <div class="card-body">
              <div>
                <el-timeline style="max-width: 1000px">
                  <el-timeline-item
                    v-for="(comment, index) in comments"
                    :key="index"
                    :timestamp="
                      comment.create_time + ' ： ' + comment.creator_name
                    "
                    type="primary"
                    :hollow="true"
                    placement="top"
                    size="large"
                  >
                    <div class="editor-content" v-html="comment.content"></div>
                  </el-timeline-item>
                </el-timeline>
              </div>
            </div>
          </el-card>
        </el-col>

        <!-- 右侧属性展示 -->
        <el-col :lg="8" :xs="8">
          <el-card>
            <el-tabs v-model="activeName">
              <el-tab-pane label="基本信息" name="1">
                <el-descriptions direction="vertical" :column="1" border>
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
                  <el-descriptions-item label="缺陷类型">
                    <y-dict-tag :options="tms_bug_type" :value="form.type" />
                  </el-descriptions-item>
                  <el-descriptions-item label="严重性">
                    <y-dict-tag
                      :options="sys_gravity_level"
                      :value="form.gravity"
                    />
                  </el-descriptions-item>
                  <el-descriptions-item label="优先级">
                    <y-dict-tag
                      :options="sys_priority_level"
                      :value="form.priority"
                    />
                  </el-descriptions-item>
                  <el-descriptions-item label="期望解决时间">{{
                    form.resolved_time_expected
                  }}</el-descriptions-item>
                  <el-descriptions-item label="开发接口人">{{
                    form.downer ? form.downer.label : ""
                  }}</el-descriptions-item>
                  <el-descriptions-item label="测试接口人">{{
                    form.towner ? form.towner.label : ""
                  }}</el-descriptions-item>
                  <el-descriptions-item label="创建人">{{
                    form.creator_name
                  }}</el-descriptions-item>
                  <el-descriptions-item label="创建时间">{{
                    form.create_time
                  }}</el-descriptions-item>
                  <el-descriptions-item label="状态">
                    <y-dict-tag
                      :options="tms_bug_status"
                      :value="form.status"
                    />
                  </el-descriptions-item>
                  <el-descriptions-item label="标签">
                    <y-tag v-model="form.tags" :editable="false" />
                  </el-descriptions-item>
                </el-descriptions>
              </el-tab-pane>
              <el-tab-pane label="相关信息" name="2">
                <el-descriptions direction="vertical" :column="1" border>
                  <el-descriptions-item label="关联需求">
                    <router-link
                      v-for="(item, index) in form.reqs"
                      :to="'/pms/requirement-info/index/' + item.id"
                      class="link-type"
                    >
                      <span>{{ index + 1 }}.{{ item.name }}</span>
                      <br />
                    </router-link>
                  </el-descriptions-item>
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
                </el-descriptions>
              </el-tab-pane>
            </el-tabs>
          </el-card>
          <br />
          <el-card>
            <div class="card-header">
              <h4><strong>操作记录</strong></h4>
            </div>
            <div class="card-body">
              <el-collapse>
                <el-collapse-item
                  v-for="record in form.history"
                  :title="record.title"
                >
                  <li v-for="sub in record.content">
                    {{ sub }}
                  </li>
                </el-collapse-item>
              </el-collapse>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <!-- 添加或修改对话框 -->
    <au-bug
      :id="id"
      v-model="open"
      :title="title"
      operate="update"
      :getMethod="getBug"
      :updateMethod="updateBug"
      @submited="submited"
      @close="open = false"
    >
    </au-bug>
    <au-comment
      :id="id"
      v-model="openBugComment"
      :title="title"
      operate="add"
      :getMethod="getBugComment"
      :addMethod="addBugComment"
      :updateMethod="updateBugComment"
      @submited="submited"
      @close="openBugComment = false"
    >
    </au-comment>
  </div>
</template>

<script setup name="BugInfo">
import { getBug, getHistory, updateBug, delBug } from "@/api/tms/bug";
import {
  getBugComment,
  addBugComment,
  updateBugComment,
} from "@/api/tms/bug/comment";
import { listBugComment } from "@/api/tms/bug/comment";
import AuBug from "./components/AuBug";
import AuComment from "./components/AuComment";

const { proxy } = getCurrentInstance();
const {
  tms_bug_status,
  sys_priority_level,
  sys_gravity_level,
  tms_bug_type,
  sys_yes_no,
} = proxy.useDict(
  "tms_bug_status",
  "sys_priority_level",
  "sys_gravity_level",
  "tms_bug_type",
  "sys_yes_no"
);

const id = ref(null);
const open = ref(false);
const title = ref("");
const loading = ref(false);
const activeName = ref("1");
const historys = ref([]);
const comments = ref([]);
const openBugComment = ref(false);

const data = reactive({
  form: {},
});

const { form } = toRefs(data);

/** 获取缺陷详情 */
function getInfo() {
  loading.value = true;
  const id = proxy.$route.params.id;
  getBug(id).then((response) => {
    form.value = response.data;
    loading.value = false;
  });
  getHistory(id).then((res) => {
    historys.value = res.data;
  });
  listBugComment({ bug: id }).then((res) => {
    comments.value = res.data;
  });
}

/** 查询某条历史记录 */
function handleCommand(command) {
  form.value = command;
}

/** 返回按钮操作 */
function handleBack() {
  proxy.$router.back();
}

/** 评论按钮操作 */
function handleComment() {
  id.value = form.value.id;
  openBugComment.value = true;
  title.value = "评论缺陷";
}

/** 修改操作 */
function handleEdit() {
  id.value = form.value.id;
  open.value = true;
  title.value = "修改缺陷";
}

/** 删除按钮操作 */
function handleDelete() {
  proxy.$modal
    .confirm('是否确认删除缺陷编号为"' + form.value.number + '"的数据项?')
    .then(() => {
      return delBug(form.value.id);
    })
    .then(() => {
      proxy.$modal.msgSuccess("删除成功");
      handleBack();
    })
    .catch(() => {});
}

/** 添加/修改对象后触发事件 */
function submited() {
  getInfo();
}
getInfo();
</script>

<style>
/* 只调整编辑器中的图片大小 */
.editor-content img {
  width: 100%;
  height: auto;
}
</style>
