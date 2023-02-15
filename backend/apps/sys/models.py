# -*- coding: utf-8 -*-

import os
import hashlib
from django.db import models
from django.contrib.auth.models import AbstractUser
from utils.models import CoreModel, table_prefix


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
        to='Post',
        verbose_name='关联岗位',
        db_constraint=False,
        help_text="关联岗位"
    )
    role = models.ManyToManyField(
        to='Role',
        related_name="sys_users_role",
        verbose_name='关联角色',
        db_constraint=False,
        help_text="关联角色"
    )
    dept = models.ForeignKey(
        null=True,
        blank=True,
        to='Dept',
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


class Post(CoreModel):
    name = models.CharField(
        null=False,
        max_length=64,
        verbose_name="岗位名称",
        help_text="岗位名称"
    )
    code = models.CharField(
        max_length=32,
        verbose_name="岗位编码",
        help_text="岗位编码"
    )

    class Meta:
        db_table = table_prefix + "system_post"
        verbose_name = '岗位管理'
        verbose_name_plural = verbose_name
        ordering = ('sort',)


class Menu(CoreModel):
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='Menu',
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="上级菜单",
        help_text="上级菜单"
    )
    icon = models.CharField(
        max_length=64,
        default="#",
        verbose_name="菜单图标",
        help_text="菜单图标"
    )
    name = models.CharField(
        max_length=64,
        verbose_name="菜单名称",
        help_text="菜单名称"
    )
    type = models.CharField(
        default='M',
        max_length=64,
        verbose_name="菜单类型",
        help_text="菜单类型"
    )
    link = models.CharField(
        null=True,
        blank=True,
        max_length=64,
        verbose_name="是否外链",
        help_text="是否外链"
    )
    path = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="路由地址",
        help_text="路由地址"
    )
    component = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="组件地址",
        help_text="组件地址"
    )
    cache = models.CharField(
        max_length=32,
        default="0",
        verbose_name="缓存状态",
        help_text="缓存状态"
    )
    visible = models.CharField(
        max_length=32,
        default="0",
        verbose_name="显示状态",
        help_text="显示状态"
    )
    query = models.CharField(
        null=True,
        blank=True,
        max_length=64,
        verbose_name="查询",
        help_text="查询"
    )
    perms = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="权限标识",
        help_text="权限标识"
    )
    nesting = models.BooleanField(
        null=True,
        blank=True,
        verbose_name="是否嵌套",
        help_text="是否嵌套"
    )
    redirect = models.CharField(
        null=True,
        blank=True,
        max_length=128,
        verbose_name="是否重定向",
        help_text="是否重定向"
    )

    class Meta:
        db_table = table_prefix + "system_menu"
        verbose_name = '菜单管理'
        verbose_name_plural = verbose_name
        ordering = ('sort',)


class DictType(CoreModel):
    name = models.CharField(
        null=True,
        blank=True,
        max_length=100,
        verbose_name="名称",
        help_text="名称"
    )
    type = models.CharField(
        max_length=100,
        verbose_name="类型",
        help_text="类型"
    )

    class Meta:
        db_table = table_prefix + 'system_dicttype'
        verbose_name = "字典类型"
        verbose_name_plural = verbose_name
        ordering = ('sort',)


class DictData(CoreModel):
    type = models.CharField(
        max_length=100,
        default='',
        verbose_name="类型",
        help_text="类型"
    )
    tagClass = models.CharField(
        null=True,
        blank=True,
        max_length=100,
        verbose_name="CSS",
        help_text="CSS"
    )
    default = models.BooleanField(
        null=True,
        blank=True,
        default=True,
        verbose_name="默认状态",
        help_text="默认状态"
    )
    label = models.CharField(
        null=True,
        blank=True,
        max_length=100,
        verbose_name="描述",
        help_text="描述"
    )
    value = models.CharField(
        null=True,
        blank=True,
        max_length=100,
        verbose_name="值",
        help_text="值"
    )
    isDefault = models.CharField(
        null=True,
        blank=True,
        max_length=100,
        verbose_name="是否默认",
        help_text="是否默认"
    )
    tagType = models.CharField(
        null=True,
        blank=True,
        max_length=100,
        verbose_name="类列表",
        help_text="类列表"
    )

    class Meta:
        db_table = table_prefix + 'system_dictdata'
        verbose_name = "字典数据"
        verbose_name_plural = verbose_name
        ordering = ('sort',)


class Dept(CoreModel):
    name = models.CharField(
        max_length=64,
        verbose_name="部门名称",
        help_text="部门名称"
    )
    owner = models.CharField(
        null=True,
        blank=True,
        max_length=32,
        verbose_name="负责人",
        help_text="负责人"
    )
    phone = models.CharField(
        null=True,
        blank=True,
        max_length=32,
        verbose_name="联系电话",
        help_text="联系电话"
    )
    email = models.EmailField(
        null=True,
        blank=True,
        max_length=32,
        verbose_name="邮箱",
        help_text="邮箱"
    )
    parent = models.ForeignKey(
        null=True,
        blank=True,
        to='Dept',
        default=None,
        on_delete=models.CASCADE,
        db_constraint=False,
        verbose_name="上级部门",
        help_text="上级部门")

    class Meta:
        db_table = table_prefix + "system_dept"
        verbose_name = '部门管理'
        verbose_name_plural = verbose_name
        ordering = ('sort',)


class Role(CoreModel):
    users = models.ManyToManyField(
        to='Users',
        related_name="sys_role_users",
        verbose_name='关联用户',
        db_constraint=False,
        help_text="关联用户"
    )
    name = models.CharField(
        max_length=64,
        verbose_name="角色名称",
        help_text="角色名称"
    )
    key = models.CharField(
        unique=True,
        max_length=64,
        verbose_name="权限字符",
        help_text="权限字符"
    )
    admin = models.BooleanField(
        default=False,
        verbose_name="是否为admin",
        help_text="是否为admin"
    )
    DATASCOPE_CHOICES = (
        (0, "仅本人数据权限"),
        (1, "本部门及以下数据权限"),
        (2, "本部门数据权限"),
        (3, "全部数据权限"),
        (4, "自定数据权限"),
    )
    data_scope = models.IntegerField(
        default=0,
        choices=DATASCOPE_CHOICES,
        verbose_name="数据权限",
        help_text="数据权限范围"
    )
    dept = models.ManyToManyField(
        to='Dept',
        db_constraint=False,
        verbose_name='数据权限-关联部门',
        help_text="数据权限-关联部门"
    )
    menu = models.ManyToManyField(
        to='Menu',
        db_constraint=False,
        verbose_name='关联菜单',
        help_text="关联菜单"
    )
    dept_check_strictly = models.BooleanField(
        default=True,
        verbose_name="是否父子联动",
        help_text="是否父子联动")
    menu_check_strictly = models.BooleanField(
        default=True,
        verbose_name="是否父子联动",
        help_text="是否父子联动"
    )
    del_flag = models.CharField(
        null=True,
        blank=True,
        max_length=32,
        verbose_name="删除标记",
        help_text="删除标记"
    )

    class Meta:
        db_table = table_prefix + 'system_role'
        verbose_name = '角色管理'
        verbose_name_plural = verbose_name
        ordering = ('sort',)


class Config(CoreModel):
    name = models.CharField(
        default="",
        max_length=100,
        verbose_name="参数名称",
        help_text="参数名称"
    )
    key = models.CharField(
        default="",
        max_length=100,
        verbose_name="参数键名",
        help_text="参数键名"
    )
    value = models.CharField(
        default="",
        max_length=50,
        verbose_name="参数键值",
        help_text="参数键值"
    )
    type = models.CharField(
        default="",
        max_length=50,
        verbose_name="系统内置",
        help_text="系统内置"
    )

    class Meta:
        db_table = table_prefix + "system_config"
        verbose_name = '配置管理'
        verbose_name_plural = verbose_name
        ordering = ('id',)


class WhiteList(CoreModel):
    url = models.CharField(
        max_length=200,
        help_text="url地址",
        verbose_name="url"
    )
    METHOD_CHOICES = (
        (0, "GET"),
        (1, "POST"),
        (2, "PUT"),
        (3, "DELETE"),
    )
    method = models.IntegerField(
        null=True,
        blank=True,
        default=0,
        verbose_name="接口请求方法",
        help_text="接口请求方法"
    )
    enable_datasource = models.BooleanField(
        blank=True,
        default=True,
        verbose_name="激活数据权限",
        help_text="激活数据权限"
    )

    class Meta:
        db_table = table_prefix + "system_whitelist"
        verbose_name = '接口白名单'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)


class LoginLog(CoreModel):
    LOGIN_TYPE_CHOICES = (
        (1, '普通登录'),
    )
    username = models.CharField(
        null=True,
        blank=True,
        max_length=32,
        verbose_name="登录用户名",
        help_text="登录用户名"
    )
    ip = models.CharField(
        null=True,
        blank=True,
        max_length=32,
        verbose_name="登录ip",
        help_text="登录ip"
    )
    agent = models.TextField(
        null=True,
        blank=True,
        verbose_name="agent信息",
        help_text="agent信息"
    )
    browser = models.CharField(
        null=True,
        blank=True,
        max_length=200,
        verbose_name="浏览器名",
        help_text="浏览器名"
    )
    os = models.CharField(
        null=True,
        blank=True,
        max_length=200,
        verbose_name="操作系统",
        help_text="操作系统"
    )
    continent = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="州",
        help_text="州"
    )
    country = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="国家",
        help_text="国家"
    )
    province = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="省份",
        help_text="省份"
    )
    city = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="城市",
        help_text="城市"
    )
    district = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="县区",
        help_text="县区"
    )
    isp = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="运营商",
        help_text="运营商"
    )
    area_code = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="区域代码",
        help_text="区域代码"
    )
    country_english = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="英文全称",
        help_text="英文全称"
    )
    country_code = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="简称",
        help_text="简称"
    )
    longitude = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="经度",
        help_text="经度"
    )
    latitude = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="纬度",
        help_text="纬度"
    )
    login_type = models.IntegerField(
        default=1,
        choices=LOGIN_TYPE_CHOICES,
        verbose_name="登录类型",
        help_text="登录类型"
    )

    class Meta:
        db_table = table_prefix + 'system_loginlog'
        verbose_name = '登录日志'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)


class OperLog(CoreModel):
    module = models.CharField(
        null=True,
        blank=True,
        max_length=64,
        verbose_name="请求模块",
        help_text="请求模块"
    )
    path = models.CharField(
        null=True,
        blank=True,
        max_length=400,
        verbose_name="请求地址",
        help_text="请求地址"
    )
    body = models.TextField(
        null=True,
        blank=True,
        verbose_name="请求参数",
        help_text="请求参数"
    )
    method = models.CharField(
        null=True,
        blank=True,
        max_length=8,
        verbose_name="请求方式",
        help_text="请求方式"
    )
    msg = models.TextField(
        null=True,
        blank=True,
        verbose_name="操作说明",
        help_text="操作说明"
    )
    ip = models.CharField(
        null=True,
        blank=True,
        max_length=32,
        verbose_name="请求ip地址",
        help_text="请求ip地址"
    )
    browser = models.CharField(
        null=True,
        blank=True,
        max_length=64,
        verbose_name="请求浏览器",
        help_text="请求浏览器"
    )
    code = models.CharField(
        null=True,
        blank=True,
        max_length=32,
        verbose_name="响应状态码",
        help_text="响应状态码"
    )
    os = models.CharField(
        null=True,
        blank=True,
        max_length=64,
        verbose_name="操作系统",
        help_text="操作系统"
    )
    result = models.TextField(
        null=True,
        blank=True,
        verbose_name="返回信息",
        help_text="返回信息"
    )

    class Meta:
        db_table = table_prefix + 'system_operlog'
        verbose_name = '操作日志'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)


def media_file_name(instance, filename):
    h = instance.md5sum
    basename, ext = os.path.splitext(filename)
    return os.path.join('files', h[0:1], h[1:2], h + ext.lower())


class FileList(CoreModel):
    name = models.CharField(
        null=True,
        blank=True,
        max_length=50,
        verbose_name="名称",
        help_text="名称"
    )
    url = models.FileField(
        upload_to=media_file_name
    )
    size = models.IntegerField(
        default=0,
        verbose_name="文件大小",
        help_text="文件大小"
    )
    md5sum = models.CharField(
        blank=True,
        max_length=36,
        verbose_name="文件md5",
        help_text="文件md5"
    )

    def save(self, *args, **kwargs):
        if not self.md5sum:  # file is new
            md5 = hashlib.md5()
            for chunk in self.url.chunks():
                md5.update(chunk)
            self.md5sum = md5.hexdigest()
        super(FileList, self).save(*args, **kwargs)

    class Meta:
        db_table = table_prefix + 'system_filelist'
        verbose_name = '文件管理'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)


class Notice(CoreModel):
    title = models.CharField(
        max_length=64,
        verbose_name="公告标题",
        help_text="公告标题"
    )
    type = models.CharField(
        max_length=32,
        verbose_name="公告类型",
        help_text="公告类型"
    )
    content = models.TextField(
        null=True,
        blank=True,
        verbose_name="公告内容",
        help_text="公告内容"
    )

    class Meta:
        db_table = table_prefix + "system_notice"
        verbose_name = '系统公告'
        verbose_name_plural = verbose_name
        ordering = ('-create_time',)
