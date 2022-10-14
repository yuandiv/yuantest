<template>
  <div>
    <el-card>
      <div class="card-header">
        <h4><strong>参数信息</strong></h4>
      </div>
      <div class="card-body">
        <el-descriptions :column="2" border>
          <el-descriptions-item label="产品名称">{{
          this.form.name
          }}</el-descriptions-item>
          <el-descriptions-item label="产品编号">{{
          this.form.number
          }}</el-descriptions-item>
          <el-descriptions-item label="产品类型">{{
          this.selectDictLabel(this.dicts["pms_product_type"], this.form.type)
          }}</el-descriptions-item>
          <el-descriptions-item label="负责人">{{
          this.form.owner_name
          }}</el-descriptions-item>
          <el-descriptions-item label="创建人">{{
          this.form.creator_name
          }}</el-descriptions-item>
          <el-descriptions-item label="创建时间">{{
          this.form.create_time
          }}</el-descriptions-item>
          <el-descriptions-item label="状态">{{
          this.selectDictLabel(
          this.dicts["pms_product_type"],
          this.form.status
          )
          }}</el-descriptions-item>
        </el-descriptions>
      </div>
    </el-card>
    <br />
    <el-card>
      <div class="card-header">
        <h4><strong>产品描述</strong></h4>
      </div>
      <div class="card-body">
        {{ this.form.desc }}
      </div>
    </el-card>
    <br />
    <el-card>
      <div class="card-header">
        <h4><strong>备注信息</strong></h4>
      </div>
      <div class="card-body">
        {{ this.form.remark }}
      </div>
    </el-card>
    <br />
    <el-card>
      <div class="card-header">
        <h4><strong>删除产品</strong></h4>
      </div>
      <div class="card-body">
        <el-label>如果您删除产品，其相关的模块、迭代、版本、等均为自动删除，请慎重考虑！</el-label>
        <el-button type="danger" style="float: right" @click="handleDelete" v-hasPermi="['pms:pro:delete']">
          删除</el-button>
      </div>
    </el-card>
  </div>
</template>
<script>
import { getProduct, delProduct } from "@/api/pms/product";
export default {
  name: "ProductInfo",
  components: {},
  data() {
    const dicts = this.useDict("pms_product_type", "sys_normal_disable");
    return {
      id: this.$route.params.id,
      form: {},
      dicts: dicts,
      labelPosition: "top",
    };
  },

  methods: {
    /** 获取产品信息 */
    getInfo() {
      getProduct(this.id).then((response) => {
        this.form = response.data;
      });
    },

    /** 删除按钮操作 */
    handleDelete() {
      this.$modal
        .confirm(
          '是否确认删除定时产品编号为"' + this.form.number + '"的数据项?'
        )
        .then(() => {
          return delProduct(this.id);
        })
        .then(() => {
          this.getList();
          this.$modal.msgSuccess("删除成功");
        })
        .catch(() => { });
    },
  },
  mounted() {
    this.getInfo();
  },
};
</script>
