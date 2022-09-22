<template>
  <div>
    <el-form ref="generalRef" :model="form" :rules="rules" :label-position="labelPosition" size="default"
      label-width="120px">
      <el-row>
        <el-col :span="24">
          <el-form-item label="产品名称" prop="name" style="width:30%">
            <el-input v-model="form.name" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="产品编号" prop="number" style="width:30%">
            <el-input v-model="form.number" placeholder="请输入产品编号" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="产品类型" prop="type" style="width:30%">
            <el-select v-model="form.type" style="width:100%" placeholder="请选择产品类型" clearable>
              <el-option v-for="dict in dicts['ptms_product_type']" :key="dict.value" :label="dict.label"
                :value="dict.value" />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="负责人" prop="owner" style="width:30%">
            <el-select v-model="form.owner" style="width:100%" placeholder="请选择负责人" clearable>
              <el-option v-for="item in owner" :key="item.id" :label="item.username" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="产品描述" prop="desc">
            <el-input v-model="form.desc" type="textarea" placeholder="请输入产品描述"></el-input>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="备注" prop="remark">
            <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"></el-input>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="删除产品" prop="remark">
            <el-card style="width:100%">
              <el-label>如果您删除产品，其相关的模块、迭代、版本、等均为自动删除，请慎重考虑！</el-label>
              <el-button type="danger">删除</el-button>
            </el-card>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>

  </div>
</template>
<script>
import { listProduct, getProduct, delProduct, addProduct, updateProduct } from "@/api/ptms/product";
import { listUser } from "@/api/system/user";
import {
  Check,
  Delete,
  Edit,
  Message,
  Search,
  Star,
} from '@element-plus/icons-vue'
export default {
  name: "ProductInfo",
  components: {},
  data() {
    const dicts = this.useDict(
      "ptms_product_type",
      "sys_normal_disable"
    );
    const rules = ref({
      number: [{ required: true, message: "产品编号不能为空", trigger: "blur" },],
      name: [{ required: true, message: "产品名称不能为空", trigger: "blur" },],
      type: [{ required: true, message: "产品类型不能为空", trigger: "blur" },],
    });
    return {
      form: {},
      rules: rules,
      dicts: dicts,
      labelPosition: 'top',
      productList: [],
      owner: [],
    }
  },
  methods: {
    /** 修改按钮操作 */
    handleUpdate(row) {
      listUser().then(
        (response) => {
          this.owner = response.data.rows;
        }
      );
      const id = row.id || this.ids;
      getProduct(id).then((response) => {
        this.form = response.data;
        this.open = true;
        this.title = "修改产品";
      });
    },

    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal
        .confirm('是否确认删除定时产品编号为"' + ids + '"的数据项?')
        .then(() => {
          return delProduct(ids);
        })
        .then(() => {
          this.getList();
          this.$modal.msgSuccess("删除成功");
        })
        .catch(() => { });
    },

    /** 提交按钮 */
    submitForm() {
      this.$refs.productRef.validate((valid) => {
        if (valid) {
          if (this.form.id != undefined) {
            updateProduct(this.form).then((response) => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addProduct(this.form).then((response) => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        };
      })
    }
  },
}
</script>
