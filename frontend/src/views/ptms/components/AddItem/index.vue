<template>
  <el-dialog :title="title" v-model="open" @open="openDialog" width="800px" append-to-body>
    <el-form ref="addRef" :model="form" :rules="rules" label-width="120px">
      <el-row>
        <el-col :span="12">
          <el-form-item label="名称" prop="name">
            <el-input v-model="form.name" placeholder="请输入名称" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="所属产品" prop="product">
            <el-select v-model="form.product" placeholder="请选择所属产品" clearable>
              <el-option v-for="item in product" :key="item.id" :label="item.name" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="责任人" prop="owner">
            <el-select v-model="form.owner" placeholder="请选择责任人" clearable>
              <el-option v-for="item in owner" :key="item.id" :label="item.username" :value="item.username" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="优先级" prop="type">
            <el-select v-model="form.type" placeholder="请选择优先级" clearable>
              <el-option v-for="dict in dicts['sys_priority_level']" :key="dict.value" :label="dict.label"
                :value="dict.value" />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>

      <el-form-item label="描述" prop="desc">
        <el-input v-model="form.desc" type="textarea" placeholder="请输入描述"></el-input>
      </el-form-item>

      <el-form-item label="备注" prop="remark">
        <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"></el-input>
      </el-form-item>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button type="primary" @click="$emit('submit')">确 定</el-button>
        <el-button @click="$emit('cancel')">取 消</el-button>
      </div>
    </template>
  </el-dialog>
</template>

<script>
export default {
  name: "AddItem",
  components: {},
  data() {
    const dicts = this.useDict(
      "sys_normal_disable",
      "sys_priority_level"
    );
    const rules = ref({
      name: [{ required: true, message: "特性名称不能为空", trigger: "blur" }],
      product: [{ required: true, message: "所属产品不能为空", trigger: "blur" }],
    })
    return {
      form: {},
      rules: rules,
      dicts: dicts,
    }
  },
  props: {
    open: {
      type: Boolean,
      default: false
    },
    title: {
      type: String,
      default: ""
    },
    product: {
      type: Array,
      default: []
    },
    owner: {
      type: Array,
      default: []
    },
  },
  emits: ['submit','cancel'],
  methods: {
    
    /** 表单验证 */
    validate(callback){
      this.$refs.addRef.validate((valid) => {
        callback(valid);
      });
    },

    /** 表单重置 */
    openDialog(){
      this.form = {
        id: undefined,
        name: undefined,
        type: undefined,
        desc: undefined,
        remark: undefined,
      };
      this.resetForm("addRef");
    }
  }
}
</script>