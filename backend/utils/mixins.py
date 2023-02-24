from rest_framework.decorators import action
from utils.json_response import JsonResponse


class HistoryModelMixin:
    """
    Retrieve a model instance.
    """

    @action(methods=['GET'], detail=True, url_path='history')
    def history(self, request, *args, **kwargs):
        instance = self.get_object()
        queryset = instance.history.all().reverse()
        data = self.get_serializer(
            queryset, many=True, request=self.request).data
        return JsonResponse(data=data, msg="获取成功")
