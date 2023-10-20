# -*- coding: utf-8 -*-

import hashlib
from django.db import models
from django.contrib.auth.models import AbstractUser
from core.models import CoreModel, table_prefix


class Users(AbstractUser, CoreModel):
    username = models.CharField(
        unique=True,
        max_length=150,
        db_index=True,
        verbose_name='用户账号',
        help_text="用户账号"
    )
    email = models.EmailField(
        null=True,
        blank=True,
        max_length=255,
        verbose_name="邮箱",
        help_text="邮箱"
    )
    mobile = models.CharField(
        null=True,
        blank=True,
        max_length=255,
        verbose_name="电话",
        help_text="电话"
    )
    avatar = models.CharField(
        null=True,
        blank=True,
        max_length=255,
        verbose_name="头像",
        help_text="头像"
    )
    name = models.CharField(
        max_length=40,
        verbose_name="姓名",
        help_text="姓名"
    )
    gender = models.CharField(
        max_length=32,
        default="2",
        verbose_name="性别",
        help_text="性别"
    )
    post = models.ManyToManyField(
        to='sys.Post',
        verbose_name='关联岗位',
        db_constraint=False,
        help_text="关联岗位"
    )
    roles = models.ManyToManyField(
        to='sys.Role',
        related_name="sys_users_roles",
        verbose_name='关联角色',
        db_constraint=False,
        help_text="关联角色"
    )
    dept = models.ForeignKey(
        null=True,
        blank=True,
        to='sys.Dept',
        on_delete=models.PROTECT,
        db_constraint=False,
        verbose_name='所属部门',
        help_text="关联部门"
    )

    def set_password(self, raw_password):
        super().set_password(hashlib.md5(raw_password.encode(encoding='UTF-8')).hexdigest())

    class Meta:
        db_table = table_prefix + "system_users"
        verbose_name = '用户管理'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)