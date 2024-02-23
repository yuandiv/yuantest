# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from apps.oms.models import Hawkeye
from apps.sys.models import Users


class HawkeyeResouces(CustomerModelResource):
    class Meta:
        model = Hawkeye
        fields = ('device__ip', 'info', 'time', 'status')
        import_id_fields = ('device__ip')
