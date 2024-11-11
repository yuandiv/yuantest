from import_export import resources
from import_export.fields import Field


class CustomerModelResource(resources.ModelResource):

    auto_import_headers = True

    def get_export_headers(self, selected_fields=None):
        vnames = {i.name: i.verbose_name for i in self.Meta.model._meta.fields}
        return [
            vnames.get(i.split("__")[0], i)
            for i in super().get_export_headers(selected_fields)
        ]

    def set_import_headers(self, headers):
        # 获取对象中字段描述及字段
        vnames = {i.verbose_name: i.name for i in self.Meta.model._meta.fields}
        # vnames.update({v.column_name: k for (k, v) in self.fields.items()})
        return [vnames.get(i, i) for i in headers]
