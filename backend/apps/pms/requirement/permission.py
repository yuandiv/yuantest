from core.permission import CustomPermission


class RequirementPermission(CustomPermission):
    def has_object_permission(self, request, view, obj):
        print(request)
