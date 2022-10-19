<template>
  <y-dialog
    v-model="open"
    :title="title"
    @open="beforeOpen"
    :before-close="beforeClose"
    width="800px"
    append-to-body
  >
    <el-form
      ref="addRef"
      :model="form"
      :rules="rules"
      :label-position="labelPosition"
      size="default"
      label-width="120px"
    >
      <div v-if="this.type === 'version'">
        <el-row>
          <el-col :span="11">
            <el-form-item label="所属产品" prop="product">
              <el-select
                :loading="loadingPro"
                @visible-change="getProductOptions"
                @change="changeProductOptions"
                v-model="form.product"
                style="width: 100%"
                placeholder="请选择所属产品"
                filterable
                clearable
              >
                <el-option
                  v-for="item in productOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="名称/编号" prop="name">
              <el-input v-model="form.name" placeholder="请输入名称/编号" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="源码地址" prop="source">
              <el-input
                v-model="form.source"
                placeholder="请输入源代码库地址，如SVN、GIT仓库地址"
              />
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="下载地址" prop="download">
              <el-input
                v-model="form.download"
                placeholder="请输入版本下载地址"
              />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="父版本" prop="parent">
              <el-select
                :loading="loadingPar"
                @visible-change="getParentOptions"
                v-model="form.parent"
                style="width: 100%"
                placeholder="请选择父版本"
                filterable
                clearable
              >
                <el-option
                  v-for="item in parentOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="负责人" prop="owner">
              <el-select
                :loading="loadingOwner"
                @visible-change="getOwnerOptions"
                v-model="form.owner"
                style="width: 100%"
                placeholder="请选择负责人"
                filterable
                clearable
              >
                <el-option
                  v-for="item in ownerOptions"
                  :key="item.id"
                  :label="item.username"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
      </div>
      <div v-else-if="this.type === 'module'">
        <el-row>
          <el-col :span="11">
            <el-form-item label="所属产品" prop="product">
              <el-select
                :loading="loadingPro"
                @visible-change="getProductOptions"
                @change="changeProductOptions"
                v-model="form.product"
                style="width: 100%"
                placeholder="请选择所属产品"
                filterable
                clearable
              >
                <el-option
                  v-for="item in productOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="所属版本" prop="version">
              <el-select
                :loading="loadingVer"
                @visible-change="getVersionOptions"
                @change="changeVersionOptions"
                v-model="form.version"
                style="width: 100%"
                placeholder="请选择所属版本"
                filterable
                clearable
              >
                <el-option
                  v-for="item in versionOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="模块名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入名称" />
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="父模块" prop="parent">
              <el-select
                :loading="loadingPar"
                @visible-change="getParentOptions"
                v-model="form.parent"
                style="width: 100%"
                placeholder="请选择父节点"
                filterable
                clearable
              >
                <el-option
                  v-for="item in parentOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="负责人" prop="owner">
              <el-select
                :loading="loadingOwner"
                @visible-change="getOwnerOptions"
                v-model="form.owner"
                style="width: 100%"
                placeholder="请选择负责人"
                filterable
                clearable
              >
                <el-option
                  v-for="item in ownerOptions"
                  :key="item.id"
                  :label="item.username"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="状态" prop="status">
              <el-radio-group v-model="form.status">
                <el-radio
                  v-for="dict in dicts['sys_normal_disable']"
                  :key="dict.value"
                  :label="dict.value"
                >
                  {{ dict.label }}
                </el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>
      </div>
      <div v-else-if="this.type === 'requirement'">
        <el-row>
          <el-col :span="11">
            <el-form-item label="所属产品" prop="product">
              <el-select
                :loading="loadingPro"
                @visible-change="getProductOptions"
                @change="changeProductOptions"
                v-model="form.product"
                style="width: 100%"
                placeholder="请选择所属产品"
                filterable
                clearable
              >
                <el-option
                  v-for="item in productOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="所属版本" prop="version">
              <el-select
                :loading="loadingVer"
                @visible-change="getVersionOptions"
                @change="changeVersionOptions"
                v-model="form.version"
                style="width: 100%"
                placeholder="请选择所属版本"
                filterable
                clearable
              >
                <el-option
                  v-for="item in versionOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="所属模块" prop="module">
              <el-select
                :loading="loadingMod"
                @visible-change="getModuleOptions"
                @change="changeModuleOptions"
                v-model="form.module"
                style="width: 100%"
                placeholder="请选择所属模块"
                filterable
                clearable
              >
                <el-option
                  v-for="item in moduleOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="需求名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入名称" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="负责人" prop="owner">
              <el-select
                :loading="loadingOwner"
                @visible-change="getOwnerOptions"
                v-model="form.owner"
                style="width: 100%"
                placeholder="请选择负责人"
                filterable
                clearable
              >
                <el-option
                  v-for="item in ownerOptions"
                  :key="item.id"
                  :label="item.username"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="优先级" prop="priority">
              <el-select
                v-model="form.priority"
                style="width: 100%"
                placeholder="请选择优先级"
                clearable
              >
                <el-option
                  v-for="dict in dicts['sys_priority_level']"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="需求来源" prop="cfrom">
              <el-select
                v-model="form.cfrom"
                style="width: 100%"
                placeholder="请选择需求来源"
                clearable
              >
                <el-option
                  v-for="dict in dicts['pms_req_cfrom']"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="需求分类" prop="type">
              <el-select
                v-model="form.type"
                style="width: 100%"
                placeholder="请选择需求分类"
                clearable
              >
                <el-option
                  v-for="dict in dicts['pms_req_type']"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="父需求" prop="parent">
              <el-select
                :loading="loadingPar"
                @visible-change="getParentOptions"
                v-model="form.parent"
                style="width: 100%"
                placeholder="请选择父节点"
                filterable
                clearable
              >
                <el-option
                  v-for="item in parentOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="状态" prop="status">
              <el-radio-group v-model="form.status">
                <el-radio
                  v-for="dict in dicts['sys_normal_disable']"
                  :key="dict.value"
                  :label="dict.value"
                >
                  {{ dict.label }}
                </el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>
      </div>
      <div v-else-if="this.type === 'testcase'">
        <el-row>
          <el-col :span="11">
            <el-form-item label="用例编号" prop="number">
              <el-input v-model="form.number" placeholder="请输入名称" />
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="用例名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入名称" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="所属产品" prop="product">
              <el-select
                :loading="loadingPro"
                @visible-change="getProductOptions"
                @change="changeProductOptions"
                v-model="form.product"
                style="width: 100%"
                placeholder="请选择所属产品"
                filterable
                clearable
              >
                <el-option
                  v-for="item in productOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="所属版本" prop="version">
              <el-select
                :loading="loadingVer"
                @visible-change="getVersionOptions"
                @change="changeVersionOptions"
                v-model="form.version"
                style="width: 100%"
                placeholder="请选择所属版本"
                filterable
                clearable
              >
                <el-option
                  v-for="item in versionOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="所属模块" prop="module">
              <el-select
                :loading="loadingMod"
                @visible-change="getModuleOptions"
                @change="changeModuleOptions"
                v-model="form.module"
                style="width: 100%"
                placeholder="请选择所属模块"
                filterable
                clearable
              >
                <el-option
                  v-for="item in moduleOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="用例类型" prop="type">
              <el-select
                v-model="form.type"
                style="width: 100%"
                placeholder="请选择用例类型"
                clearable
              >
                <el-option
                  v-for="dict in dicts['tms_tc_type']"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="用例级别" prop="level">
              <el-select
                v-model="form.level"
                style="width: 100%"
                placeholder="请选择用例级别"
                clearable
              >
                <el-option
                  v-for="dict in dicts['sys_priority_level']"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>

          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="适用阶段" prop="stage">
              <el-select
                v-model="form.stage"
                style="width: 100%"
                placeholder="请选择适用阶段"
                clearable
              >
                <el-option
                  v-for="dict in dicts['tms_tc_stage']"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="是否可自动化" prop="isauto">
              <el-select
                v-model="form.isauto"
                style="width: 100%"
                placeholder="请选择用例级别"
                clearable
              >
                <el-option
                  v-for="dict in dicts['sys_yes_no']"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="状态" prop="status">
              <el-radio-group v-model="form.status">
                <el-radio
                  v-for="dict in dicts['sys_normal_disable']"
                  :key="dict.value"
                  :label="dict.value"
                >
                  {{ dict.label }}
                </el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="关联需求" prop="reqs">
              <el-select
                :loading="loadingReq"
                @visible-change="getReqsOptions"
                v-model="form.reqs"
                style="width: 100%"
                placeholder="请选择关联需求"
                filterable
                clearable
                multiple
              >
                <el-option
                  v-for="item in reqsOptions"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="预置条件" prop="precondition">
              <el-input
                v-model="form.precondition"
                type="textarea"
                placeholder="请输入预置条件"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="组网环境" prop="net">
              <el-input
                v-model="form.net"
                type="textarea"
                placeholder="请输入组网环境"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="自动化参数" prop="autoparams">
              <el-input
                v-model="form.autoparams"
                type="textarea"
                placeholder="请输入自动化参数"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="操作步骤" prop="steps">
              <el-input
                v-model="form.steps"
                type="textarea"
                placeholder="请输入操作步骤"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="期望结果" prop="expect">
              <el-input
                v-model="form.expect"
                type="textarea"
                placeholder="请输入期望结果"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
      </div>
      <div v-else>
        <el-row>
          <el-col :span="11">
            <el-form-item label="产品名称" prop="name">
              <el-input
                v-model="form.name"
                placeholder="请输入产品名称"
                clearable
              />
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="产品编号" prop="number">
              <el-input
                v-model="form.number"
                placeholder="请输入产品编号"
                clearable
              />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="11">
            <el-form-item label="产品类型" prop="type">
              <el-select
                v-model="form.type"
                style="width: 100%"
                placeholder="请选择产品类型"
                filterable
                clearable
              >
                <el-option
                  v-for="dict in dicts['pms_product_type']"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="2" class="text-center">
            <span class="text-gray-500" />
          </el-col>
          <el-col :span="11">
            <el-form-item label="负责人" prop="owner">
              <el-select
                :loading="loadingOwner"
                @visible-change="getOwnerOptions"
                v-model="form.owner"
                style="width: 100%"
                placeholder="请选择负责人"
                filterable
                clearable
              >
                <el-option
                  v-for="item in ownerOptions"
                  :key="item.id"
                  :label="item.username"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
      </div>
      <div>
        <el-row>
          <el-col :span="24">
            <el-form-item label="描述" prop="desc">
              <el-input
                v-model="form.desc"
                type="textarea"
                placeholder="请输入描述"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row v-if="this.type === 'requirement'">
          <el-col :span="24">
            <el-form-item label="验收标准" prop="criteria">
              <el-input
                v-model="form.criteria"
                type="textarea"
                placeholder="请输入标准"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="备注" prop="remark">
              <el-input
                v-model="form.remark"
                type="textarea"
                placeholder="请输入内容"
              ></el-input>
            </el-form-item>
          </el-col>
        </el-row>
      </div>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="submit">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </template>
  </y-dialog>
</template>

<script>
import {
  getProduct,
  listProduct,
  addProduct,
  updateProduct,
} from "@/api/pms/product";
import {
  getVersion,
  listVersion,
  addVersion,
  updateVersion,
} from "@/api/pms/version";
import {
  getModule,
  listModule,
  addModule,
  updateModule,
} from "@/api/pms/module";
import {
  getRequirement,
  listRequirement,
  addRequirement,
  updateRequirement,
} from "@/api/pms/requirement";
import {
  listTestCase,
  getTestCase,
  delTestCase,
  addTestCase,
  updateTestCase,
} from "@/api/tms/testcase";
import { listUser } from "@/api/system/user";
import YDialog from "@/components/YDialog";

export default {
  name: "AddItem",
  components: { YDialog },
  data() {
    const dicts = this.useDict(
      "sys_yes_no",
      "pms_product_type",
      "sys_priority_level",
      "sys_normal_disable",
      "pms_req_cfrom",
      "pms_req_type",
      "tms_tc_type",
      "tms_tc_stage",
    );
    const queryParams = ref({
      nopaginate: true,
      name: undefined,
      product: undefined,
      version: undefined,
      module: undefined,
    });

    return {
      form: {},
      dicts: dicts,
      loadingPro: false,
      loadingVer: false,
      loadingMod: false,
      loadingReq: false,
      loadingOwner: false,
      loadingPar: false,
      labelPosition: "top",
      reqsOptions: [],
      ownerOptions: [],
      moduleOptions: [],
      productOptions: [],
      parentOptions: [],
      versionOptions: [],
      queryParams: queryParams,
    };
  },
  props: {
    id: {
      type: Number,
      default: null,
    },
    open: {
      type: Boolean,
      default: false,
    },
    type: {
      type: String,
      default: "product",
    },
    title: {
      type: String,
      default: "",
    },
    operType: {
      type: String,
      default: "add",
    },
  },
  computed: {
    get() {
      switch (this.type) {
        case "version":
          return getVersion;
          break;
        case "module":
          return getModule;
          break;
        case "requirement":
          return getRequirement;
          break;
        case "testcase":
          return getTestCase;
          break;
        default:
          return getProduct;
          break;
      }
    },

    add() {
      switch (this.type) {
        case "version":
          return addVersion;
          break;
        case "module":
          return addModule;
          break;
        case "requirement":
          return addRequirement;
          break;
        case "testcase":
          return addTestCase;
          break;
        default:
          return addProduct;
          break;
      }
    },

    update() {
      switch (this.type) {
        case "version":
          return updateVersion;
          break;
        case "module":
          return updateModule;
          break;
        case "requirement":
          return updateRequirement;
          break;
        case "testcase":
          return updateTestCase;
          break;
        default:
          return updateProduct;
          break;
      }
    },

    list() {
      switch (this.type) {
        case "version":
          return listVersion;
          break;
        case "module":
          return listModule;
          break;
        case "requirement":
          return listRequirement;
          break;
        case "testcase":
          return listTestCase;
          break;
        default:
          return listProduct;
          break;
      }
    },

    rules() {
      switch (this.type) {
        case "version":
          return {
            product: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "版本名称不能为空", trigger: "blur" },
            ],
          };
          break;
        case "module":
          return {
            product: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "模块名称不能为空", trigger: "blur" },
            ],
          };
          break;
        case "requirement":
          return {
            product: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            version: [
              { required: true, message: "版本名称不能为空", trigger: "blur" },
            ],
            module: [
              { required: true, message: "模块名称不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "需求名称不能为空", trigger: "blur" },
            ],
            owner: [
              { required: true, message: "负责人不能为空", trigger: "blur" },
            ],
            priority: [
              { required: true, message: "优先级不能为空", trigger: "blur" },
            ],
            desc: [
              { required: true, message: "需求描述不能为空", trigger: "blur" },
            ],
            criteria: [
              { required: true, message: "验收标准不能为空", trigger: "blur" },
            ],
          };
          break;
        case "testcase":
          return {
            number: [
              { required: true, message: "用例编号不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "需求名称不能为空", trigger: "blur" },
            ],
            product: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            version: [
              { required: true, message: "版本名称不能为空", trigger: "blur" },
            ],
            module: [
              { required: true, message: "模块名称不能为空", trigger: "blur" },
            ],
            level: [
              { required: true, message: "需求名称不能为空", trigger: "blur" },
            ],
            stage: [
              { required: true, message: "负责人不能为空", trigger: "blur" },
            ],
            isauto: [
              { required: true, message: "优先级不能为空", trigger: "blur" },
            ],
            status: [
              { required: true, message: "需求描述不能为空", trigger: "blur" },
            ],
            reqs: [
              { required: true, message: "验收标准不能为空", trigger: "blur" },
            ],
            steps: [
              { required: true, message: "验收标准不能为空", trigger: "blur" },
            ],
            expect: [
              { required: true, message: "验收标准不能为空", trigger: "blur" },
            ],
          };
          break;
        default:
          return {
            number: [
              { required: true, message: "产品编号不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            type: [
              { required: true, message: "产品类型不能为空", trigger: "blur" },
            ],
          };
          break;
      }
    },
  },
  methods: {
    afterSumbit() {
      this.$emit("afterSumbit");
    },

    beforeClose() {
      this.$emit("beforeClose");
    },

    // initOptions(x, y, t = "name") {
    //   if (x) {
    //     let r = [{}];
    //     r[0]["id"] = x;
    //     r[0][t] = y;
    //     return r;
    //   }
    // },

    /** 表单初始化更新 */
    init() {
      this.get(this.id).then((response) => {
        this.form = response.data;
        this.productOptions = this.initOptions(
          this.form.product,
          this.form.product_name
        );
        this.versionOptions = this.initOptions(
          this.form.version,
          this.form.version_name
        );
        this.moduleOptions = this.initOptions(
          this.form.module,
          this.form.module_name
        );
        this.ownerOptions = this.initOptions(
          this.form.owner,
          this.form.owner_name,
          "username"
        );
        this.parentOptions = this.initOptions(
          this.form.parent,
          this.form.parent_name
        );
        this.reqsOptions = this.initOptions(
          this.form.reqs,
          this.form.parent_name
        );
      });
    },

    /** 表单重置 */
    reset() {
      this.form = {
        id: undefined,
        name: undefined,
        product: undefined,
        version: undefined,
        module: undefined,
        owner: undefined,
        status: "0",
        priority: "0",
        parent: undefined,
        cfrom: undefined,
        type: undefined,
        criteria: undefined,
        desc: undefined,
        remark: undefined,
      };
      this.resetForm("addRef");
    },

    /** 获取产品列表 */
    getProductOptions(val) {
      if (val) {
        this.loadingPro = true;
        listProduct(this.queryParams).then((response) => {
          this.productOptions = response.data;
          this.loadingPro = false;
        });
      }
    },

    /** 获取选中的产品对象信息 */
    changeProductOptions(val) {
      this.queryParams.product = val;
      this.form.module = undefined;
      this.form.parent = undefined;
    },

    /** 获取版本列表 */
    getVersionOptions(val) {
      if (val) {
        this.loadingVer = true;
        listVersion(this.queryParams).then((response) => {
          this.versionOptions = response.data;
          this.loadingVer = false;
        });
      }
    },

    /** 获取选中的版本对象信息 */
    changeVersionOptions(val) {
      this.queryParams.version = val;
      this.form.module = undefined;
      this.form.parent = undefined;
    },

    /** 获取模块列表 */
    getModuleOptions(val) {
      if (val) {
        this.loadingMod = true;
        listModule(this.queryParams).then((response) => {
          this.loadingMod = false;
          this.moduleOptions = response.data;
        });
      }
    },

    /** 获取选中的模块对象信息 */
    changeModuleOptions(val) {
      this.queryParams.module = val;
      this.form.parent = undefined;
    },

    /** 获取需求列表 */
    getReqsOptions(val) {
      if (val) {
        this.loadingReq = true;
        listRequirement(this.queryParams).then((response) => {
          this.loadingReq = false;
          this.reqsOptions = response.data;
        });
      }
    },

    /** 获取用户列表 */
    getOwnerOptions(val) {
      if (val) {
        this.loadingOwner = true;
        listUser(this.queryParams).then((response) => {
          this.loadingOwner = false;
          this.ownerOptions = response.data;
        });
      }
    },

    /** 获取需求列表 */
    getParentOptions(val) {
      if (val) {
        this.loadingPar = true;
        this.list(this.queryParams).then((response) => {
          this.loadingPar = false;
          this.parentOptions = response.data;
        });
      }
    },

    /** 打开对话框事件 */
    beforeOpen() {
      switch (this.operType) {
        case "update":
          this.init();
        default:
          this.reset();
      }
    },

    /** 提交按钮事件 */
    submit() {
      this.$refs.addRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            this.update(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.afterSumbit();
            });
          } else {
            this.add(this.form).then((response) => {
              this.$modal.msgSuccess("新增成功");
              this.afterSumbit();
            });
          }
        }
      });
    },

    /** 关闭按钮事件 */
    cancel() {
      this.beforeClose();
    },
  },
};
</script>
