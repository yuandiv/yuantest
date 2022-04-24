from imp import IMP_HOOK
from django.contrib.auth.models import User, Group
from django.contrib import auth
from django.contrib.auth import login
from django.shortcuts import redirect
from rest_framework import viewsets
from rest_framework.decorators import action
from rest_framework.views import APIView
from auth.serializers import UserSerializer, GroupSerializer,LoginSerializer
from auth.utils.json_response import SuccessResponse, ErrorResponse,DetailResponse
from captcha.views import CaptchaStore,captcha_image
import base64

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

class CaptchaView(APIView):
    """
    获取验证码。
    """
    def get(self, request):
        hashkey = CaptchaStore.generate_key()
        id = CaptchaStore.objects.filter(hashkey=hashkey).first().id
        imgage = captcha_image(request, hashkey)
        # 将图片转换为base64
        image_base = base64.b64encode(imgage.content)
        json_data = {"key": id, "image_base": "data:image/png;base64," + image_base.decode('utf-8')}
        return SuccessResponse(data=json_data)

class LoginView(APIView):
    """
    登录系统
    """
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
            return redirect('/')
        else:
            return ErrorResponse(msg="账号/密码错误")

class LogoutView(APIView):
    """
    退出系统
    """
    def post(self, request):
        return DetailResponse(msg="注销成功")

