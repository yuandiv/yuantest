<template>
  <div>
    <el-form
      ref="generalRef"
      :model="form"
      :rules="rules"
      :label-position="labelPosition"
      size="default"
      label-width="120px"
    >
      <el-row>
        <el-col :span="24">
          <el-form-item label="产品名称" prop="name" style="width: 30%">
            <el-input v-model="form.name" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="产品编号" prop="number" style="width: 30%">
            <el-input v-model="form.number" placeholder="请输入产品编号" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="产品类型" prop="type" style="width: 30%">
            <el-select
              v-model="form.type"
              style="width: 100%"
              placeholder="请选择产品类型"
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
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="负责人" prop="owner" style="width: 30%">
            <el-select
              @focus="getOwnerList"
              v-model="form.owner"
              style="width: 100%"
              placeholder="请选择负责人"
              clearable
            >
              <el-option
                v-for="item in ownerList"
                :key="item.id"
                :label="item.username"
                :value="item.id"
              />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="产品描述" prop="desc">
            <el-input
              v-model="form.desc"
              type="textarea"
              placeholder="请输入产品描述"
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
      <el-row>
        <el-col :span="24">
          <el-form-item label="删除产品" prop="remark">
            <el-card style="width: 100%">
              <el-label
                >如果您删除产品，其相关的模块、迭代、版本、等均为自动删除，请慎重考虑！</el-label
              >
              <el-button
                type="danger"
                style="float: right"
                @click="handleDelete"
                v-hasPermi="['pms:product:remove']"
              >
                删除</el-button
              >
            </el-card>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
  </div>
</template>
<script>
import { getProduct, delProduct, updateProduct } from "@/api/pms/product";
import { listUser } from "@/api/system/user";
export default {
  name: "ProductInfo",
  components: {},
  data() {
    const dicts = this.useDict("pms_product_type", "sys_normal_disable");
    const rules = ref({
      number: [
        { required: true, message: "产品编号不能为空", trigger: "blur" },
      ],
      name: [{ required: true, message: "产品名称不能为空", trigger: "blur" }],
      type: [{ required: true, message: "产品类型不能为空", trigger: "blur" }],
    });
    return {
      id: this.$route.params.id,
      form: {},
      rules: rules,
      dicts: dicts,
      labelPosition: "top",
      productList: [],
      ownerList: [],
    };
  },
  methods: {
    /** 获取产品信息 */
    getObject() {
      getProduct(this.id).then((response) => {
        this.form = response.data;
      });
    },
    /** 删除按钮操作 */
    handleDelete() {
      this.$modal
        .confirm('是否确认删除定时产品编号为"' + ids + '"的数据项?')
        .then(() => {
          return delProduct(ids);
        })
        .then(() => {
          this.getList();
          this.$modal.msgSuccess("删除成功");
        })
        .catch(() => {});
    },

    /** 提交按钮 */
    handleUpdate() {
      this.$refs.productRef.validate((valid) => {
        if (valid) {
          updateProduct(this.form).then((response) => {
            this.$modal.msgSuccess("修改成功");
            this.open = false;
            this.getList();
          });
        }
      });
    },

    /** 获取负责人列表 */
    getOwnerList() {
      listUser().then((response) => {
        this.ownerList = response.data;
      });
    },
  },
  mounted() {
    this.getOwnerList();
    this.getObject();
  },
};
</script>
