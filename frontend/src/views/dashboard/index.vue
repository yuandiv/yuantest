<template>
  <div class="app-container home">
    <el-row :gutter="20">
      <el-col :sm="24" :lg="4">
        <blockquote class="text-warning" style="font-size: 14px">
          <h3>用例导入导出</h3>
          支持从 Excel 表批量导入用例、在线管理；也支持用例导出、本地备份
        </blockquote>
        <hr />
      </el-col>
      <el-col :sm="24" :lg="4">
        <blockquote class="text-success" style="font-size: 14px">
          <h3>测试情况概览</h3>
          管理个人常用的用例库，快速了解测试计划的进度和通过率
        </blockquote>
        <hr />
      </el-col>
      <el-col :sm="24" :lg="4">
        <blockquote class="text-info" style="font-size: 14px">
          <h3>任务高效管理</h3>
          实现任务多参数、多选择、多模式的调度，提供任务执行进度和通过率看板
        </blockquote>
        <hr />
      </el-col>
      <el-col :sm="24" :lg="4">
        <blockquote class="text-danger" style="font-size: 14px">
          <h3>系统权限控制</h3>
          支持为不同用户组配置不同权限，支持为用例库、测试计划单独配置权限
        </blockquote>
        <hr />
      </el-col>
      <el-col :sm="24" :lg="4">
        <blockquote class="text-info" style="font-size: 14px">
          <h3>多层分类组织</h3>
          支持树状结构展示相应产品逻辑，支持多种查询，用例与任务无缝衔接
        </blockquote>
        <hr />
      </el-col>
      <el-col :sm="24" :lg="4">
        <blockquote class="text-regular" style="font-size: 14px">
          <h3>测试报告模版</h3>
          支持自定义组装测试报告模板、适配不同业务场景
        </blockquote>
        <hr />
      </el-col>
    </el-row>
    <el-row :gutter="20">
      <el-col :sm="24" :lg="24" style="padding-left: 20px">
        <h2>测试管理框架</h2>
        <p>
          所谓工欲善其事，必先利其器，有了事半功倍的工具，自然能提高工作效率，软件测试管理系统就是建立软件测试管理体系、保证软件测试顺利进行的利器。建立软件测试管理体系的主要目的是确保软件测试在软件质量保证中发挥应有的关键作用：
          软件产品的监视和测量
          对软件产品的特性进行监视和测量，主要依据软件需求规格说明书，验证产品是否满足要求。所开发的软件产品是否可以交付，要预先设定质量指标，并进行测试，只有符合预先设定的指标，才可以交付。
          对不符合要求的产品的识别和控制
          对于软件测试中发现的软件缺陷，要认真记录它们的属性和处理措施，并进行跟踪，直至最终解决。在排除软件缺陷之后，要再次进行验证。
          产品设计和开发的验证
          通过设计测试用例对需求分析、软件设计、程序代码进行验证，确保程序代码与软件设计说明书的一致，以及软件设计说明书与需求规格说明书的一致。对于验证中发现的不合格现象，同样要认真记录和处理，并跟踪解决。解决之后，也要再次进行验证。
          软件过程的监视和测量
          从软件测试中可以获取大量关于软件过程及其结果的数据和信息，它们可用于判断这些过程的有效性，为软件过程的正常运行和持续改进提供决策依据。
        </p>
        <p>
          <b>当前版本:</b> <span>v{{ version }}</span>
        </p>
      </el-col>
    </el-row>
  </div>
</template>

<script setup name="Index">
const version = ref("3.8.3");

function goTarget(url) {
  window.open(url, "__blank");
}
</script>

<style scoped lang="scss">
.home {
  blockquote {
    padding: 10px 20px;
    margin: 0 0 20px;
    font-size: 17.5px;
    border-left: 5px solid #eee;
  }
  hr {
    margin-top: 20px;
    margin-bottom: 20px;
    border: 0;
    border-top: 1px solid #eee;
  }
  .col-item {
    margin-bottom: 20px;
  }

  ul {
    padding: 0;
    margin: 0;
  }

  font-family: "open sans", "Helvetica Neue", Helvetica, Arial, sans-serif;
  font-size: 13px;
  color: #0a8be1;
  overflow-x: hidden;

  ul {
    list-style-type: none;
  }

  h4 {
    margin-top: 0px;
  }

  h2 {
    margin-top: 10px;
    font-size: 26px;
    font-weight: 100;
  }

  p {
    margin-top: 10px;

    b {
      font-weight: 700;
    }
  }

  .update-log {
    ol {
      display: block;
      list-style-type: decimal;
      margin-block-start: 1em;
      margin-block-end: 1em;
      margin-inline-start: 0;
      margin-inline-end: 0;
      padding-inline-start: 40px;
    }
  }
}
</style>

