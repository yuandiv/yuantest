# -*- coding: utf-8 -*-

from import_export import resources
from apps.pms.models import Version


class VersionResouces(resources.ModelResource):
    class Meta:
        model = Version
