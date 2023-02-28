# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.pms.models import Product, Module
from apps.tms.models import TestCase
from apps.sys.models import Users


class TestCaseResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    module = fields.Field(column_name='module', attribute='module',
                          widget=ForeignKeyWidget(Module, field='name'))
    # step = fields.Field()
    # exp = fields.Field()

    # def before_import_row(self, row, **kwargs):
    #     step = row['step'].split('/n')
    #     exp = row['exp'].split('/n')
    #     row['steps'] = [{'id': i+1, 'step': step[i], 'exp': exp[i]}
    #                     for i in range(0, len(step))]
    #     row.pop('step')
    #     row.pop('exp')

    # def get_import_fields(self):
    #     return ('number', 'name', 'product', 'module', 'level',
    #             'type', 'stage', 'isauto', 'precondition', 'steps', 'remark')

    class Meta:
        model = TestCase
        fields = ('number', 'name', 'product', 'module', 'level',
                  'type', 'stage', 'isauto', 'precondition', 'step', 'exp', 'remark')
        import_id_fields = ('number',)
        export_order = fields

    # @staticmethod
    # def dehydrate_step(instance: TestCase):
    #     content = ''
    #     for s in instance.steps:
    #         content = content + '%s.%s\n' % (s['id'], s['step'])
    #     return content

    # @staticmethod
    # def dehydrate_exp(instance: TestCase):
    #     content = ''
    #     for s in instance.steps:
    #         content = content + '%s.%s\n' % (s['id'], s['exp'])
    #     return content
