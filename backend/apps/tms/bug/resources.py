# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from import_export.fields import Field
from import_export.widgets import ForeignKeyWidget
from apps.pms.models import Product, Module, Version
from apps.tms.models import Bug
from apps.sys.models import Users
from bs4 import BeautifulSoup


class BugResouces(CustomerModelResource):
    product = Field(attribute="product", widget=ForeignKeyWidget(Product, field="name"))
    module = Field(attribute="module", widget=ForeignKeyWidget(Module, field="name"))
    version = Field(attribute="version", widget=ForeignKeyWidget(Version, field="name"))
    owner = Field(attribute="owner", widget=ForeignKeyWidget(Users, field="name"))

    @staticmethod
    def dehydrate_description(instance: Bug):
        return BeautifulSoup(instance.description, "lxml").get_text(strip=True)

    class Meta:
        model = Bug
        fields = (
            "number",
            "name",
            "product",
            "module",
            "version",
            "gravity",
            "owner",
            "description",
            "status",
            "remark",
        )
        import_id_fields = ("number",)
        export_order = fields
