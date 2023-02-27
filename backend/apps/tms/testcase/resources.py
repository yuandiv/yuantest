# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget, ManyToManyWidget
from apps.pms.models import Product, Module
from apps.tms.models import TestCase, Bug, Requirement
from apps.sys.models import Users


class TestCaseResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    module = fields.Field(column_name='module', attribute='module',
                          widget=ForeignKeyWidget(Module, field='name'))
    bugs = fields.Field(column_name='bugs', attribute='bugs',
                        widget=ManyToManyWidget(Bug, field='number', separator='|'))
    reqs = fields.Field(column_name='reqs', attribute='reqs',
                        widget=ManyToManyWidget(Requirement, field='name', separator='|'))
    steps = fields.Field()
    exps = fields.Field()

    class Meta:
        model = TestCase
        fields = ('number', 'name', 'product', 'module', 'level',
                  'type', 'stage', 'isauto', 'precondition', 'steps', 'exps', 'remark')
        import_id_fields = ('number')
        export_order = fields

        def dehydrate_steps(self, instance):
            content = ''
            for s in instance.steps:
                content = content + '%s.%s\n' % (s['id'], s['step'])
            return content

        def dehydrate_exps(self, instance):
            content = ''
            for s in instance.steps:
                content = content + '%s.%s\n' % (s['id'], s['exp'])
            return content
