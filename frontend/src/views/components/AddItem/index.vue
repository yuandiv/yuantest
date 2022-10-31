<template>
  <y-dialog v-model="open" :title="title" @open="beforeOpen" :before-close="beforeClose" width="800px" append-to-body>
    <el-form ref="addRef" :model="form" :rules="getRules" :label-position="labelPosition" size="default"
      label-width="120px">
      <el-row :gutter="10" v-for="row in getDatas">
        <el-col :span="24 / row.length" v-for="col in row">
          <el-form-item :label="col.label" :prop="col.prop">
            <y-select v-if="col.component === 'Select'" v-model="form[col.prop]" :placeholder="col.placeholder"
              :options="col.options" :type="col.type" :getOptions="col.getOptions" :params="this.queryParams"
              @change="col.change" :multiple="col.multiple" />
            <y-radio v-else-if="col.component === 'Radio'" v-model="form[col.prop]" :options="col.options" />
            <el-date-picker v-else-if="col.component === 'DatePicker'" v-model="form[col.prop]" :type="col.type"
              :placeholder="col.placeholder" :default-time="col.defaultTime" style="width: 100%" />
            <el-input v-else="col.component === 'Input'" v-model="form[col.prop]" :type="col.type"
              :placeholder="col.placeholder" />
          </el-form-item>
        </el-col>
      </el-row>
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
import { listProduct } from "@/api/pms/product";
import { listVersion } from "@/api/pms/version";
import { listModule } from "@/api/pms/module";
import { listRequirement } from "@/api/pms/requirement";
import { listTestCase } from "@/api/tms/testcase";
import { listUser } from "@/api/system/user";
import YDialog from "@/components/YDialog";
import YSelect from "@/components/YSelect";
import YRadio from "@/components/YRadio";

export default {
  name: "AddItem",
  components: { YDialog, YSelect, YRadio },
  data() {
    const dicts = this.useDict(
      "sys_yes_no",
      "sys_gravity_level",
      "sys_priority_level",
      "sys_normal_disable",
      "pms_product_type",
      "pms_req_cfrom",
      "pms_req_type",
      "tms_tc_type",
      "tms_tc_stage",
      "tms_bug_type",
      "tms_mod_type"
    );
    const queryParams = ref({
      nopaginate: true,
      product: undefined,
      version: undefined,
      module: undefined,
      name: undefined,
    });
    return {
      form: {},
      dicts: dicts,
      labelPosition: "top",
      queryParams: queryParams,
    };
  },
  props: {
    id: { type: Number, default: null },
    open: { type: Boolean, default: false },
    type: { type: String, default: "product" },
    title: { type: String, default: "" },
    operType: { type: String, default: "add" },
    getMethod: { type: Function, default: undefined },
    addMethod: { type: Function, default: undefined },
    updateMethod: { type: Function, default: undefined },
  },
  computed: {
    getDatas: {
      // getter
      get() {
        switch (this.type) {
          case "version":
            return [
              [
                {
                  label: "所属产品",
                  prop: "product",
                  component: "Select",
                  placeholder: "请选择所属产品",
                  options: this.initOptions(
                    this.form.product,
                    this.form.product_name
                  ),
                  getOptions: listProduct,
                  change: this.changeProductOptions,
                },
                {
                  label: "名称/编号",
                  prop: "name",
                  component: "Input",
                  placeholder: "请输入名称/编号",
                },
              ],
              [
                {
                  label: "源码地址",
                  prop: "source",
                  component: "Input",
                  placeholder: "请输入源代码库地址，如SVN、GIT仓库地址",
                },
                {
                  label: "下载地址",
                  prop: "download",
                  component: "Input",
                  placeholder: "请输入版本下载地址",
                },
              ],
              [
                {
                  label: "父版本",
                  prop: "parent",
                  component: "Select",
                  placeholder: "请选择父版本",
                  options: this.initOptions(
                    this.form.parent,
                    this.form.parent_name
                  ),
                  getOptions: listVersion,
                },
                {
                  label: "负责人",
                  prop: "owner",
                  component: "Select",
                  placeholder: "请选择负责人",
                  options: this.initOptions(
                    this.form.owner,
                    this.form.owner_name
                  ),
                  getOptions: listUser,
                },
              ],
              [
                {
                  label: "版本描述",
                  prop: "desc",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入描述",
                },
              ],
              [
                {
                  label: "备注",
                  prop: "remark",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入内容",
                },
              ],
            ];
          case "module":
            return [
              [
                {
                  label: "模块名称",
                  prop: "name",
                  component: "Input",
                  placeholder: "请输入名称",
                },
                {
                  label: "模块类型",
                  prop: "type",
                  component: "Select",
                  placeholder: "请选择模块类型",
                  type: "dict",
                  options: this.dicts["tms_mod_type"],
                  change: this.changeModTypeOptions,
                },
              ],
              [
                {
                  label: "所属产品",
                  prop: "product",
                  component: "Select",
                  placeholder: "请选择所属产品",
                  options: this.initOptions(
                    this.form.product,
                    this.form.product_name
                  ),
                  getOptions: listProduct,
                  change: this.changeProductOptions,
                },
                {
                  label: "父模块",
                  prop: "parent",
                  component: "Select",
                  placeholder: "请选择父模块",
                  options: this.initOptions(
                    this.form.parent,
                    this.form.parent_name
                  ),
                  getOptions: listModule,
                },
              ],
              [
                {
                  label: "SDX别名",
                  prop: "pfSdx",
                  component: "Input",
                  placeholder: "请输入SDX别名",
                },
                {
                  label: "过滤条件",
                  prop: "pfFilter",
                  component: "Input",
                  placeholder: "请输入过滤条件",
                }
              ],
              [
                {
                  label: "字段类型",
                  prop: "pfType",
                  component: "Input",
                  placeholder: "请输入字段类型",
                },
                {
                  label: "字段长度",
                  prop: "pfLength",
                  component: "Input",
                  placeholder: "请输入字段长度",
                }
              ],
              [
                {
                  label: "负责人",
                  prop: "owner",
                  component: "Select",
                  placeholder: "请选择负责人",
                  options: this.initOptions(
                    this.form.owner,
                    this.form.owner_name
                  ),
                  getOptions: listUser,
                },
                {
                  label: "状态",
                  prop: "status",
                  component: "Radio",
                  options: this.dicts["sys_normal_disable"],
                },
              ],
              [
                {
                  label: "是否解析",
                  prop: "status",
                  component: "Radio",
                  options: this.dicts["sys_normal_disable"],
                },
                {
                  label: "是否通联",
                  prop: "status",
                  component: "Radio",
                  options: this.dicts["sys_normal_disable"],
                },
              ],
              [
                {
                  label: "模块描述",
                  prop: "desc",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入描述",
                },
              ],
              [
                {
                  label: "字段示例",
                  prop: "demo",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入字段示例",
                },
              ],
              [
                {
                  label: "备注",
                  prop: "remark",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入内容",
                },
              ],
            ];
          case "requirement":
            return [
              [
                {
                  label: "需求名称",
                  prop: "name",
                  component: "Input",
                  placeholder: "请输入名称",
                },
              ],
              [
                {
                  label: "所属产品",
                  prop: "product",
                  component: "Select",
                  placeholder: "请选择所属产品",
                  options: this.initOptions(
                    this.form.product,
                    this.form.product_name
                  ),
                  getOptions: listProduct,
                  change: this.changeProductOptions,
                },
                {
                  label: "所属模块",
                  prop: "module",
                  component: "Select",
                  placeholder: "请选择所属模块",
                  options: this.initOptions(
                    this.form.module,
                    this.form.module_name
                  ),
                  getOptions: listModule,
                  change: this.changeModuleOptions,
                },
              ],
              [
                {
                  label: "负责人",
                  prop: "owner",
                  component: "Select",
                  placeholder: "请选择负责人",
                  options: this.initOptions(
                    this.form.owner,
                    this.form.owner_name
                  ),
                  getOptions: listUser,
                },
                {
                  label: "优先级",
                  prop: "priority",
                  component: "Select",
                  placeholder: "请选择优先级",
                  options: this.dicts["sys_priority_level"],
                },
              ],
              [
                {
                  label: "需求来源",
                  prop: "cfrom",
                  component: "Select",
                  placeholder: "请选择需求来源",
                  options: this.dicts["pms_req_cfrom"],
                },
                {
                  label: "需求分类",
                  prop: "type",
                  component: "Select",
                  placeholder: "请选择需求分类",
                  options: this.dicts["pms_req_type"],
                },
              ],
              [
                {
                  label: "父需求",
                  prop: "parent",
                  component: "Select",
                  placeholder: "请选择父需求",
                  options: this.initOptions(
                    this.form.parent,
                    this.form.parent_name
                  ),
                  getOptions: listRequirement,
                },
                {
                  label: "状态",
                  prop: "status",
                  component: "Radio",
                  options: this.dicts["sys_normal_disable"],
                },
              ],
              [
                {
                  label: "需求描述",
                  prop: "desc",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入描述",
                },
              ],
              [
                {
                  label: "验收标准",
                  prop: "criteria",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入验收标准",
                },
              ],
              [
                {
                  label: "备注",
                  prop: "remark",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入内容",
                },
              ],
            ];
          case "testcase":
            return [
              [
                {
                  label: "用例名称",
                  prop: "name",
                  component: "Input",
                  placeholder: "请输入用例名称",
                },
              ],
              [
                {
                  label: "用例编号",
                  prop: "number",
                  component: "Input",
                  placeholder: "请输入用例编号",
                },
                {
                  label: "所属产品",
                  prop: "product",
                  component: "Select",
                  placeholder: "请选择所属产品",
                  options: this.initOptions(
                    this.form.product,
                    this.form.product_name
                  ),
                  getOptions: listProduct,
                  change: this.changeProductOptions,
                },
              ],
              [
                {
                  label: "所属模块",
                  prop: "module",
                  component: "Select",
                  placeholder: "请选择所属模块",
                  options: this.initOptions(
                    this.form.version,
                    this.form.version_name
                  ),
                  getOptions: listModule,
                  change: this.changeModuleOptions,
                },
                {
                  label: "用例类型",
                  prop: "type",
                  component: "Select",
                  type: 'dict',
                  placeholder: "请选择用例类型",
                  options: this.dicts["tms_tc_type"],
                },
              ],
              [
                {
                  label: "用例级别",
                  prop: "level",
                  component: "Select",
                  type: 'dict',
                  placeholder: "请选择用例级别",
                  options: this.dicts["sys_priority_level"],
                },
                {
                  label: "适用阶段",
                  prop: "stage",
                  component: "Select",
                  type: 'dict',
                  placeholder: "请选择适用阶段",
                  options: this.dicts["tms_tc_stage"],
                },
              ],
              [
                {
                  label: "是否可自动化",
                  prop: "isauto",
                  component: "Radio",
                  options: this.dicts["sys_yes_no"],
                },
                {
                  label: "状态",
                  prop: "status",
                  component: "Radio",
                  options: this.dicts["sys_normal_disable"],
                },
              ],
              [
                {
                  label: "关联需求",
                  prop: "reqs",
                  component: "Select",
                  placeholder: "请选择关联需求",
                  multiple: true,
                  getOptions: listRequirement,
                },
              ],
              [
                {
                  label: "预置条件",
                  prop: "precondition",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入预置条件",
                },
              ],
              [
                {
                  label: "自动化参数",
                  prop: "params",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入自动化参数",
                },
              ],
              [
                {
                  label: "用例步骤",
                  prop: "steps",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入用例步骤",
                },
              ],
              [
                {
                  label: "备注",
                  prop: "remark",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入内容",
                },
              ],
            ];
          case "bug":
            return [
              [
                {
                  label: "标题",
                  prop: "name",
                  component: "Input",
                  placeholder: "请输入标题",
                },
              ],
              [
                {
                  label: "所属产品",
                  prop: "product",
                  component: "Select",
                  placeholder: "请选择所属产品",
                  options: this.initOptions(
                    this.form.product,
                    this.form.product_name
                  ),
                  getOptions: listProduct,
                  change: this.changeProductOptions,
                },
                {
                  label: "所属模块",
                  prop: "module",
                  component: "Select",
                  placeholder: "请选择所属模块",
                  options: this.initOptions(
                    this.form.module,
                    this.form.module_name
                  ),
                  getOptions: listModule,
                  change: this.changeModuleOptions,
                },
              ],
              [

                {
                  label: "影响版本",
                  prop: "impactVer",
                  component: "Select",
                  placeholder: "请选择影响版本",
                  options: this.initOptions(
                    this.form.impactVer,
                    this.form.impactVer_name
                  ),
                  getOptions: listVersion,
                },
                {
                  label: "关联用例",
                  prop: "tcs",
                  component: "Select",
                  placeholder: "请选择关联用例",
                  multiple: true,
                  getOptions: listTestCase,
                },
              ],
              [
                {
                  label: "缺陷类型",
                  prop: "type",
                  component: "Select",
                  type: 'dict',
                  placeholder: "请选择缺陷类型",
                  options: this.dicts["tms_bug_type"],
                },
                {
                  label: "严重性",
                  prop: "gravity",
                  component: "Select",
                  type: 'dict',
                  placeholder: "请选择严重性",
                  options: this.dicts["sys_gravity_level"],
                },
              ],
              [
                {
                  label: "优先级",
                  prop: "priority",
                  component: "Select",
                  type: 'dict',
                  placeholder: "请选择优先级",
                  options: this.dicts["sys_priority_level"],
                },
                {
                  label: "期望解决时间",
                  prop: "expClosedTime",
                  component: "DatePicker",
                  placeholder: "请选择期望解决时间",
                  type: 'datetime',

                },
              ],
              [
                {
                  label: "负责人",
                  prop: "owner",
                  component: "Select",
                  placeholder: "请选择负责人",
                  options: this.initOptions(
                    this.form.owner,
                    this.form.owner_name
                  ),
                  getOptions: listUser,
                },
                {
                  label: "是否线上问题",
                  prop: "isOnline",
                  component: "Radio",
                  options: this.dicts["sys_yes_no"],
                },
              ],
              [
                {
                  label: "缺陷描述",
                  prop: "desc",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入描述",
                },
              ],
              [
                {
                  label: "备注",
                  prop: "remark",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入内容",
                },
              ],
            ];
          default:
            return [
              [
                {
                  label: "产品名称",
                  prop: "name",
                  component: "Input",
                  placeholder: "请输入产品名称",
                },
                {
                  label: "产品编号",
                  prop: "number",
                  component: "Input",
                  placeholder: "请输入产品编号",
                },
              ],
              [
                {
                  label: "产品类型",
                  prop: "type",
                  component: "Select",
                  type: 'dict',
                  placeholder: "请选择产品类型",
                  options: this.dicts["pms_product_type"],
                },
                {
                  label: "负责人",
                  prop: "owner",
                  component: "Select",
                  placeholder: "请选择负责人",
                  options: this.initOptions(
                    this.form.owner,
                    this.form.owner_name
                  ),
                  getOptions: listUser,
                },
              ],
              [
                {
                  label: "状态",
                  prop: "status",
                  component: "Radio",
                  options: this.dicts["sys_normal_disable"],
                },
              ],
              [
                {
                  label: "产品描述",
                  prop: "desc",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入产品描述",
                },
              ],
              [
                {
                  label: "备注",
                  prop: "remark",
                  component: "Input",
                  type: "textarea",
                  placeholder: "请输入内容",
                },
              ],
            ];
        }
      },
      // setter
      set(newValue) {
        return newValue
      }
    },
    getRules() {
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
        case "module":
          return {
            product: [
              { required: true, message: "产品名称不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "模块名称不能为空", trigger: "blur" },
            ],
          };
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
        case "testcase":
          return {
            number: [
              { required: true, message: "用例编号不能为空", trigger: "blur" },
            ],
            name: [
              { required: true, message: "用例名称不能为空", trigger: "blur" },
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
              { required: true, message: "用例类型不能为空", trigger: "blur" },
            ],
            stage: [
              { required: true, message: "适用阶段不能为空", trigger: "blur" },
            ],
            isauto: [
              { required: true, message: "是否可自动化不能为空", trigger: "blur" },
            ],
            status: [
              { required: true, message: "需求描述不能为空", trigger: "blur" },
            ],
            desc: [
              { required: true, message: "用例描述不能为空", trigger: "blur" },
            ],
          };
        case "bug":
          return {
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
            impactVer: [
              { required: true, message: "影响版本名称不能为空", trigger: "blur" },
            ],
            type: [
              { required: true, message: "缺陷类型不能为空", trigger: "blur" },
            ],
            gravity: [{ required: true, message: "严重性不能为空", trigger: "blur" },],
            priority: [{ required: true, message: "优先级不能为空", trigger: "blur" },],
            expClosedTime: [
              { required: true, message: "期望解决时间不能为空", trigger: "blur" },
            ],
            owner: [
              { required: true, message: "负责人不能为空", trigger: "blur" },
            ],
            tcs: [
              { required: true, message: "关联用例不能为空", trigger: "blur" },
            ],
            isOnline: [
              { required: true, message: "是否线上缺陷不能为空", trigger: "blur" },
            ],
            desc: [
              { required: true, message: "缺陷描述不能为空", trigger: "blur" },
            ],
          };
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
      }
    },
  },
  methods: {
    /** 获取选中的产品对象信息 */
    changeProductOptions(val) {
      this.queryParams.product = val;
      this.form.version = undefined;
      this.form.module = undefined;
      this.form.parent = undefined;
    },

    /** 获取选中的模块对象信息 */
    changeModuleOptions(val) {
      this.queryParams.module = val;
      this.form.parent = undefined;
    },

    /** 获取选中的模块对象信息 */
    changeModTypeOptions(val) {
      console.log(this.getDatas)
      this.getDatas = [
        [
          {
            label: "协议名称",
            prop: "name",
            component: "Input",
            placeholder: "请输入名称",
          },
          {
            label: "模块类型",
            prop: "type",
            component: "Select",
            placeholder: "请选择模块类型",
            type: "dict",
            options: this.dicts["tms_mod_type"],
            change: this.changeModTypeOptions,
          },
        ],
        [
          {
            label: "所属产品",
            prop: "product",
            component: "Select",
            placeholder: "请选择所属产品",
            options: this.initOptions(
              this.form.product,
              this.form.product_name
            ),
            getOptions: listProduct,
            change: this.changeProductOptions,
          },
          {
            label: "父模块",
            prop: "parent",
            component: "Select",
            placeholder: "请选择父模块",
            options: this.initOptions(
              this.form.parent,
              this.form.parent_name
            ),
            getOptions: listModule,
          },
        ],
        [
          {
            label: "SDX别名",
            prop: "pfSdx",
            component: "Input",
            placeholder: "请输入SDX别名",
          },
          {
            label: "过滤条件",
            prop: "pfFilter",
            component: "Input",
            placeholder: "请输入过滤条件",
          }
        ],
        [
          {
            label: "字段类型",
            prop: "pfType",
            component: "Input",
            placeholder: "请输入字段类型",
          },
          {
            label: "字段长度",
            prop: "pfLength",
            component: "Input",
            placeholder: "请输入字段长度",
          }
        ],
        [
          {
            label: "负责人",
            prop: "owner",
            component: "Select",
            placeholder: "请选择负责人",
            options: this.initOptions(
              this.form.owner,
              this.form.owner_name
            ),
            getOptions: listUser,
          },
          {
            label: "状态",
            prop: "status",
            component: "Radio",
            options: this.dicts["sys_normal_disable"],
          },
        ],
        [
          {
            label: "是否解析",
            prop: "status",
            component: "Radio",
            options: this.dicts["sys_normal_disable"],
          },
          {
            label: "是否通联",
            prop: "status",
            component: "Radio",
            options: this.dicts["sys_normal_disable"],
          },
        ],
        [
          {
            label: "模块描述",
            prop: "desc",
            component: "Input",
            type: "textarea",
            placeholder: "请输入描述",
          },
        ],
        [
          {
            label: "字段示例",
            prop: "demo",
            component: "Input",
            type: "textarea",
            placeholder: "请输入字段示例",
          },
        ],
        [
          {
            label: "备注",
            prop: "remark",
            component: "Input",
            type: "textarea",
            placeholder: "请输入内容",
          },
        ],
      ];

    },

    /** 打开对话框事件 */
    beforeOpen() {
      switch (this.operType) {
        case "update":
          this.getMethod(this.id).then((res) => {
            this.form = res.data;
            this.queryParams.product = this.form.product
            this.queryParams.version = this.form.version
            this.queryParams.module = this.form.model
          });
        default:
          this.form = {
            isauto: "Y",
            isOnline: "N",
            status: "0",
            priority: "0",
          };
          this.resetForm("addRef");
      }
    },

    afterSumbit() {
      this.$emit("afterSumbit");
    },

    beforeClose() {
      this.$emit("beforeClose");
    },

    /** 提交按钮事件 */
    submit() {
      this.$refs.addRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            this.updateMethod(this.form).then((res) => {
              this.$modal.msgSuccess("修改成功");
              this.afterSumbit();
            });
          } else {
            this.addMethod(this.form).then((res) => {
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
