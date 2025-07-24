# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from .models import OnlineDocument


class OnlineDocumentResouces(CustomerModelResource):
    class Meta:
        model = OnlineDocument
        fields = ('title')
        import_id_fields = ('title')
