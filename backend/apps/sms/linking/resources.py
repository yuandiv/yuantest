# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.sms.models import Linking


class LinkingResouces(resources.ModelResource):
    class Meta:
        model = Linking
        fields = ('name', 'remark')
        import_id_fields = ('name',)
        export_order = fields
