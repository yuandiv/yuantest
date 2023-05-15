# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.pts.models import Filtering


class FilteringResouces(resources.ModelResource):
    class Meta:
        model = Filtering
        fields = ('name', 'remark')
        import_id_fields = ('name',)
        export_order = fields
