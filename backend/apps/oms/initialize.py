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

        ]
        dict_data = [

        ]
        self.save(DictType, dict_type, "字典类型")
        self.save(DictData, dict_data, "字典数据")

    def init_menu(self):
        """
        初始化菜单表-运维管理
        """
        oms = uuid.uuid4()
        oms_device = uuid.uuid4()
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
                "sort": 5,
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
