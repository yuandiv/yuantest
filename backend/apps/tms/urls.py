# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path("testplan/", include("apps.tms.testplan.urls")),
    path("testdesign/", include("apps.tms.testdesign.urls")),
    path("testcase/", include("apps.tms.testcase.urls")),
    path("job/", include("apps.tms.job.urls")),
    path("bug/", include("apps.tms.bug.urls")),
    path("testreport/", include("apps.tms.testreport.urls")),
]
urlpatterns += router.urls
