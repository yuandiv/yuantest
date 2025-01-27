# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from apps.oms.models import Hawkeye


class HawkeyeResouces(CustomerModelResource):
    class Meta:
        model = Hawkeye
        fields = ("host__address", "message", "create_time", "status")
        import_id_fields = "host__address"
