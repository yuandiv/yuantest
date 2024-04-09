# -*- coding: utf-8 -*-


import os
import uuid
import django
from datetime import datetime
from core.initialize import Initialize
from apps.sys.models import Menu, DictType, DictData

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'application.settings')
django.setup()


class Init(Initialize):

    def init_dict(self):
        dict_type = [
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "设备类型",
                "type": "oms_device_type",
                "remark": ""
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "操作系统",
                "type": "oms_oper_system",
                "remark": ""
            },
        ]
        dict_data = [
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "default": True,
                "id": uuid.uuid4(),
                "type": "oms_device_type",
                "sort": 1,
                "label": "Dut(被测件)",
                "value": "0",
                "tagType": "default",
                "tagClass": "",
                "remark": ""
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "default": True,
                "id": uuid.uuid4(),
                "type": "oms_device_type",
                "sort": 2,
                "label": "PC(客户端)",
                "value": "1",
                "tagType": "default",
                "tagClass": "",
                "remark": ""
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "default": True,
                "id": uuid.uuid4(),
                "type": "oms_device_type",
                "sort": 3,
                "label": "PServer(服务器)",
                "value": "2",
                "tagType": "default",
                "tagClass": "",
                "remark": ""
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "default": True,
                "id": uuid.uuid4(),
                "type": "oms_device_type",
                "sort": 4,
                "label": "Switch(交换机)",
                "value": "3",
                "tagType": "default",
                "tagClass": "",
                "remark": ""
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "default": True,
                "id": uuid.uuid4(),
                "type": "oms_device_type",
                "sort": 5,
                "label": "Router(路由器)",
                "value": "4",
                "tagType": "default",
                "tagClass": "",
                "remark": ""
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "default": True,
                "id": uuid.uuid4(),
                "type": "oms_device_type",
                "sort": 6,
                "label": "Tester(测试仪)",
                "value": "5",
                "tagType": "default",
                "tagClass": "",
                "remark": ""
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "default": True,
                "id": uuid.uuid4(),
                "type": "oms_oper_system",
                "sort": 1,
                "label": "Linux",
                "value": "0",
                "tagType": "default",
                "tagClass": "",
                "remark": "Linux"
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "default": True,
                "id": uuid.uuid4(),
                "type": "oms_oper_system",
                "sort": 2,
                "label": "Windows",
                "value": "1",
                "tagType": "default",
                "tagClass": "",
                "remark": "Windwos"
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "default": True,
                "id": uuid.uuid4(),
                "type": "oms_oper_system",
                "sort": 3,
                "label": "Mac OS",
                "value": "2",
                "tagType": "default",
                "tagClass": "",
                "remark": "Mac OS"
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "default": True,
                "id": uuid.uuid4(),
                "type": "oms_oper_system",
                "sort": 4,
                "label": "其他",
                "value": "3",
                "tagType": "default",
                "tagClass": "",
                "remark": "其他"
            },
        ]
        self.save(DictType, dict_type, "字典类型")
        self.save(DictData, dict_data, "字典数据")

    def init_menu(self):
        """
        初始化菜单表-运维管理
        """
        oms = uuid.uuid4()
        oms_env = uuid.uuid4()
        oms_device = uuid.uuid4()
        oms_hawkeye = uuid.uuid4()
        self.menu_oms_data = [
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": oms,
                "name": "运维管理",
                "type": "M",
                "icon": "operation",
                "path": "/oms",
                "component": "Layout",
                "perms": None,
                "nesting": True,
                "redirect": "noRedirect",
                "parent_id": None,
                "sort": 4,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": oms_env,
                "name": "环境管理",
                "type": "C",
                "icon": "env",
                "path": "env",
                "component": "oms/env/index",
                "perms": "oms:env:list",
                "parent_id": oms,
                "sort": 1,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "环境查询",
                "type": "F",
                "icon": "#",
                "perms": "oms:env:query",
                "parent_id": oms_env,
                "sort": 1,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "环境新增",
                "type": "F",
                "icon": "#",
                "perms": "oms:env:add",
                "parent_id": oms_env,
                "sort": 2,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "环境修改",
                "type": "F",
                "icon": "#",
                "perms": "oms:env:edit",
                "parent_id": oms_env,
                "sort": 3,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "环境删除",
                "type": "F",
                "icon": "#",
                "perms": "oms:env:delete",
                "parent_id": oms_env,
                "sort": 4,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "环境导入",
                "type": "F",
                "icon": "#",
                "perms": "oms:env:import",
                "parent_id": oms_env,
                "sort": 5,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "环境导出",
                "type": "F",
                "icon": "#",
                "perms": "oms:env:export",
                "parent_id": oms_env,
                "sort": 6,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": oms_device,
                "name": "设备管理",
                "type": "C",
                "icon": "device",
                "path": "device",
                "component": "oms/device/index",
                "perms": "oms:device:list",
                "parent_id": oms,
                "sort": 1,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "设备查询",
                "type": "F",
                "icon": "#",
                "perms": "oms:device:query",
                "parent_id": oms_device,
                "sort": 1,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "设备新增",
                "type": "F",
                "icon": "#",
                "perms": "oms:device:add",
                "parent_id": oms_device,
                "sort": 2,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "设备修改",
                "type": "F",
                "icon": "#",
                "perms": "oms:device:edit",
                "parent_id": oms_device,
                "sort": 3,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "设备删除",
                "type": "F",
                "icon": "#",
                "perms": "oms:device:delete",
                "parent_id": oms_device,
                "sort": 4,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "设备导入",
                "type": "F",
                "icon": "#",
                "perms": "oms:device:import",
                "parent_id": oms_device,
                "sort": 5,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "设备导出",
                "type": "F",
                "icon": "#",
                "perms": "oms:device:export",
                "parent_id": oms_device,
                "sort": 6,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": oms_hawkeye,
                "name": "鹰眼监控",
                "type": "C",
                "icon": "hawkeye",
                "path": "hawkeye",
                "component": "oms/hawkeye/index",
                "perms": "oms:hawkeye:list",
                "parent_id": oms,
                "sort": 3,
            },
        ]
        self.save(Menu, self.menu_oms_data, "菜单表")

    def run(self):
        self.init_dict()
        self.init_menu()


def main(reset=False):
    Init(reset).run()
    pass


if __name__ == '__main__':
    main()
