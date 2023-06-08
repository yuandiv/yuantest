# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from import_export.fields import Field
from import_export.widgets import ForeignKeyWidget
from apps.pms.models import Product, Module
from apps.tms.models import TestCase
from apps.sys.models import Users
from apps.tms.testcase.widget import *
import json


class TestCaseImportResouces(CustomerModelResource):
    product = Field(attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    module = Field(attribute='module',
                          widget=ModuleForeignKeyWidget(Module, field='name'))
    step = Field(attribute='step', column_name='操作步骤')
    exp = Field(attribute='exp', column_name='预期结果')
    pcap = Field(attribute='pcap', column_name='样本数据')
    rule = Field(attribute='rule', column_name='样本规则')

    def import_row(self, row, instance, **kwargs):
        step = [i for i in row['steps'].split('\n') if(i != '')]
        exp = [i for i in row['预期结果'].split('\n') if(i != '')]
        pcap = [i for i in row['样本数据'].split('\n') if(i != '')] if row['样本数据'] else None
        rule = [i for i in row['样本规则'].split('\n') if(i != '')] if row['样本规则'] else None
        if(pcap and rule):
            row['steps'] = [{'id': i+1, 'step': step[i], 'exp': exp[i], 'pcap': pcap[i], 'rule': rule[i] }
                            for i in range(0, len(step))]
        elif(pcap):
            row['steps'] = [{'id': i+1, 'step': step[i], 'exp': exp[i], 'pcap': pcap[i]}
                            for i in range(0, len(step))]
        else:
            row['steps'] = [{'id': i+1, 'step': step[i], 'exp': exp[i]}
                            for i in range(0, len(step))]
        # widgets采用json.loads()方法以字符串形式加载该字段内容
        row['steps'] = json.dumps(row['steps'])
        row.pop('预期结果')
        row.pop('样本数据')
        row.pop('样本规则')
        return super().import_row(row, instance, **kwargs)

    class Meta:
        model = TestCase
        fields = ('number', 'name', 'product', 'module', 'level',
                  'type', 'stage', 'isauto', 'precondition', 'steps','remark')
        import_id_fields = ('number',)
        export_order = fields

class TestCaseExportResouces(CustomerModelResource):
    product = Field(attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    module = Field(attribute='module',
                          widget=ForeignKeyWidget(Module, field='name'))
    step = Field(column_name='操作步骤')
    exp = Field(column_name='预期结果')
    pcap = Field(column_name='样本数据')
    rule = Field(column_name='样本规则')

    class Meta:
        model = TestCase
        fields = ('number', 'name', 'product', 'module', 'level',
                  'type', 'stage', 'isauto', 'precondition', 'step', 'exp', 'pcap', 'rule', 'remark')
        import_id_fields = ('number',)
        export_order = fields

    @staticmethod
    def dehydrate_step(instance: TestCase):
        content = ''
        for s in instance.steps:
            content = content + '%s.%s\n' % (s.get('id'), s.get('step'))
        return content

    @staticmethod
    def dehydrate_exp(instance: TestCase):
        content = ''
        for s in instance.steps:
            content = content + '%s.%s\n' % (s.get('id'), s.get('exp'))
        return content
    
    @staticmethod
    def dehydrate_pcap(instance: TestCase):
        content = ''
        for s in instance.steps:
            content = content + '%s.%s\n' % (s.get('id'), s.get('pcap'))
        return content
    
    @staticmethod
    def dehydrate_rule(instance: TestCase):
        content = ''
        for s in instance.steps:
            content = content + '%s.%s\n' % (s.get('id'), s.get('rule'))
        return content
