from core.resources import CustomerModelResource
from import_export.fields import Field
from apps.tms.models import JobLog
from apps.tms.job.utils.results import *


class JobLogResources(CustomerModelResource):
    status = Field(column_name='用例状态')
    analysis = Field(column_name='分析结论')
    step = Field(column_name='操作步骤')
    exp = Field(column_name='预期值')
    actual = Field(column_name='实际值')
    result = Field(column_name='执行结果')

    class Meta:
        model = JobLog
        fields = ('number', 'name', 'level', 'precondition', 'status', 'analysis',
                  'remark', 'step', 'exp', 'actual', 'result')
        import_id_fields = ('number',)
        export_order = fields

    @staticmethod
    def dehydrate_status(instance: JobLog):
        return status_dict.get(instance.status) if (instance.status) else instance.status

    @staticmethod
    def dehydrate_analysis(instance: JobLog):
        return analysis_dict.get(instance.analysis) if (instance.analysis) else instance.analysis

    @staticmethod
    def dehydrate_step(instance: JobLog):
        content = ''
        for step in instance.steps:
            content = content + '%s.%s\n' % (step.get('id'), step.get('step'))
        return content

    @staticmethod
    def dehydrate_exp(instance: JobLog):
        content = ''
        for step in instance.steps:
            content = content + '%s.%s\n' % (step.get('id'), step.get('exp'))
        return content

    @staticmethod
    def dehydrate_actual(instance: JobLog):
        content = ''
        for step in instance.steps:
            content = content + \
                '%s.%s\n' % (step.get('id'), step.get('actual'))
        return content

    @staticmethod
    def dehydrate_result(instance: JobLog):
        content = ''
        for step in instance.steps:
            result = step.get('result')
            content = content + '%s.%s\n' % (step.get('id'), result_dict.get(result)) if (
                result) else (content + '%s.%s\n' % (step.get('id'), result))
        return content
