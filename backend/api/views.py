from django.contrib.auth.models import User, Group
from django.contrib import auth
from django.contrib.auth import login
from django.shortcuts import redirect
from rest_framework import viewsets
from rest_framework.decorators import action
from rest_framework.views import APIView
from api.serializers import UserSerializer, GroupSerializer,LoginSerializer
from api.utils.json_response import SuccessResponse, ErrorResponse

class UserViewSet(viewsets.ModelViewSet):
    """
    允许用户查看或编辑的API路径。
    """
    queryset = User.objects.all().order_by('-date_joined')
    serializer_class = UserSerializer

class GroupViewSet(viewsets.ModelViewSet):
    """
    允许组查看或编辑的API路径。
    """
    queryset = Group.objects.all()
    serializer_class = GroupSerializer

class LoginAPIView(APIView):
    """接口文档的登录接口"""
    serializer_class = LoginSerializer
    authentication_classes = []
    permission_classes = []

    def post(self, request):
        username = request.data.get('username')
        password = request.data.get('password')
        user_obj = auth.authenticate(request, username=username,
                                     password=password)
        if user_obj:
            login(request, user_obj)
            # return redirect('/')
            return SuccessResponse(msg="OK")
        else:
            return ErrorResponse(msg="账号/密码错误")

