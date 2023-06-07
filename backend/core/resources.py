
from import_export import resources
from import_export.fields import Field

class CustomerModelResource(resources.ModelResource):
    def get_export_headers(self):
        vnames = {i.name:i.verbose_name for i in self.Meta.model._meta.fields}
        return [vnames.get(i.split('__')[0],i) for i in super().get_export_headers()]
    

    def set_import_headers(self,headers):
        vnames = {i.verbose_name:i.name for i in self.Meta.model._meta.fields}
        return [vnames.get(i) for i in headers]
    