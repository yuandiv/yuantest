# -*- coding: utf-8 -*-

from django.contrib import admin
from .models import TestPlan, TestCase, Job, JobExecution, JobLog, JobPlugin, Bug

admin.site.register(TestPlan)
admin.site.register(TestCase)
admin.site.register(Job)
admin.site.register(JobExecution)
admin.site.register(JobLog)
admin.site.register(JobPlugin)
admin.site.register(Bug)
