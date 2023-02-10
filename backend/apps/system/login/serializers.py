# -*- coding: utf-8 -*-

from application import settings
from datetime import datetime, timedelta
from captcha.views import CaptchaStore
from django.utils.translation import gettext_lazy as _
from django.contrib.auth.hashers import make_password
from apps.utils.request_util import save_login_log
from apps.utils.serializers import CustomModelSerializer
from apps.utils.validator import CustomValidationError
from rest_framework import serializers, status
from rest_framework_simplejwt.serializers import TokenObtainPairSerializer
from apps.system.models import Users


class LoginSerializer(TokenObtainPairSerializer):
    """
    登录的序列化器:
    重写djangorestframework-simplejwt的序列化器
    """
    captcha = serializers.CharField(
        max_length=6, required=False, allow_null=True)

    class Meta:
        model = Users
        fields = "__all__"
        read_only_fields = ["id"]

    default_error_messages = {
        'no_active_account': _('账号/密码不正确')
    }

    def validate(self, attrs):
        captcha = self.initial_data.get('captcha', None)
        if settings.CAPTCHA_STATE:
            if captcha is None:
                raise CustomValidationError("验证码不能为空")
            self.image_code = CaptchaStore.objects.filter(
                id=self.initial_data['id']).first()
            five_minute_ago = datetime.now() - timedelta(hours=0, minutes=5, seconds=0)
            if self.image_code and five_minute_ago > self.image_code.expiration:
                self.image_code and self.image_code.delete()
                raise CustomValidationError('验证码过期')
            else:
                if self.image_code and (self.image_code.response == captcha or self.image_code.challenge == captcha):
                    self.image_code and self.image_code.delete()
                else:
                    self.image_code and self.image_code.delete()
                    raise CustomValidationError("图片验证码错误")
        data = super().validate(attrs)
        # 记录登录日志
        request = self.context.get('request')
        request.user = self.user
        save_login_log(request=request)
        return {
            "code": status.HTTP_200_OK,
            "msg": "操作成功",
            "data": data
        }


class ApiLoginSerializer(CustomModelSerializer):
    """接口文档登录-序列化器"""
    username = serializers.CharField()
    password = serializers.CharField()

    class Meta:
        model = Users
        fields = ['username', 'password']
