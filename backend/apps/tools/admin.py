# -*- coding: utf-8 -*-

from django.contrib import admin
from .models import AnalysisJob, AnalysisFile, AnalysisInfo

admin.site.register(AnalysisJob)
admin.site.register(AnalysisFile)
admin.site.register(AnalysisInfo)
