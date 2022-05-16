from api.system.models import WhiteList
from api.utils.serializers import CustomModelSerializer
from api.utils.viewset import CustomModelViewSet


class WhiteListSerializer(CustomModelSerializer):
    """
    接口白名单-序列化器
    """

    class Meta:
        model = WhiteList
        fields = "__all__"
        read_only_fields = ["id"]


class WhiteListViewSet(CustomModelViewSet):
    """
    接口白名单
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = WhiteList.objects.all()
    serializer_class = WhiteListSerializer
    # permission_classes = []