# -*- coding: utf-8 -*-
"""
测试用例（Testcase）专用工具函数

包含 testcase 的自动补全和产品内创建逻辑，
从 function_tools.py 中拆分至此，保持模块单一职责。
"""

from difflib import SequenceMatcher
from django.db import transaction

from .function_tools import _get_model, _create_object


def _auto_fill_testcase_fields(data, notes=None):
    """
    自动补全测试用例的必填字段（module_id 和 number）
    供 smart_create 和其他创建路径复用
    """
    if notes is None:
        notes = []

    # 1. 模块：如果已有 product_id 但没有 module_id，自动选择产品下的第一个模块
    if "product_id" in data and "module_id" not in data:
        Module = _get_model("module")
        if Module:
            first_module = Module.objects.filter(product_id=data["product_id"]).first()
            if first_module:
                data["module_id"] = str(first_module.id)
                notes.append(f"自动选择模块: {first_module.name}")

    # 2. 编号：如果未指定 number，自动生成唯一编号（使用 select_for_update 防并发冲突）
    if "number" not in data:
        TestCase = _get_model("testcase")
        Product = _get_model("product")
        if TestCase and Product:
            try:
                product = Product.objects.get(id=data.get("product_id"))
                prefix = product.name[:4].upper() if product.name else "TC"
                with transaction.atomic():
                    last_tc = (
                        TestCase.objects.filter(product=product, number__startswith=prefix)
                        .select_for_update()
                        .order_by("-number")
                        .first()
                    )
                    if last_tc and last_tc.number:
                        try:
                            seq = int(last_tc.number.split("-")[-1]) + 1
                        except (ValueError, IndexError):
                            seq = 1
                    else:
                        seq = 1
                    data["number"] = f"{prefix}-{seq:03d}"
            except Exception:
                data["number"] = f"TC-{TestCase.objects.count() + 1:03d}"

    # 3. 枚举字段默认值
    defaults = {
        "status": "0",
        "level": "2",
        "type": "0",
        "stage": "0",
        "isauto": "N",
        "script_source": "manual",
    }
    for field, default in defaults.items():
        if field not in data:
            data[field] = default

    # 4. 需求默认空列表
    if "reqs" not in data:
        data["reqs"] = []


def _create_testcase_in_product(args, user=None):
    """
    在指定产品下创建测试用例（一步完成：自动解析产品名称→查找ID→补全必填字段→创建用例）
    适用于用户说"在产品X中创建一个测试用例"的场景
    只需提供 product_name 和 testcase_data.name，其他必填字段自动补全
    """
    product_name = args.get("product_name")
    module_name = args.get("module_name")
    testcase_data = args.get("testcase_data", {})

    if not product_name:
        return {"error": "缺少 product_name 参数"}

    # 查找产品（复用 smart_create 的优化匹配逻辑：精确优先，模糊自动选最佳）
    Product = _get_model("product")
    if not Product:
        return {"error": "未找到产品模型"}

    # 精确匹配优先
    objs = list(Product.objects.filter(name__exact=product_name)[:5])
    auto_matched = False
    match_note = ""

    if not objs:
        # 模糊匹配
        objs = list(Product.objects.filter(name__icontains=product_name)[:5])

    if not objs:
        return {"error": f"未找到产品: {product_name}"}

    if len(objs) > 1:
        # 多匹配时自动选最佳（与 smart_create 逻辑一致）
        best_obj = max(
            objs, key=lambda o: SequenceMatcher(None, o.name, product_name).ratio()
        )
        auto_matched = True
        match_note = f"自动选择了最相似的匹配: {best_obj.name}"
        obj = best_obj
    else:
        obj = objs[0]

    # 填充 product_id
    testcase_data["product_id"] = str(obj.id)

    # ===== 自动补全必填字段 =====

    # 1. 模块：如果未指定 module_id，自动选择产品下的第一个模块
    Module = _get_model("module")
    if Module and "module_id" not in testcase_data:
        if module_name:
            # 通过模块名称查找
            modules = list(
                Module.objects.filter(product_id=obj.id, name__icontains=module_name)[
                    :5
                ]
            )
            if modules:
                best_module = modules[0]
                if len(modules) > 1:
                    best_module = max(
                        modules,
                        key=lambda m: SequenceMatcher(
                            None, m.name, module_name
                        ).ratio(),
                    )
                testcase_data["module_id"] = str(best_module.id)
                if match_note:
                    match_note += f"；模块自动匹配: {best_module.name}"
                else:
                    match_note = f"模块自动匹配: {best_module.name}"
            else:
                return {"error": f"在产品「{obj.name}」下未找到模块: {module_name}"}
        else:
            # 未指定模块名称，自动选择产品下的第一个模块
            first_module = Module.objects.filter(product_id=obj.id).first()
            if first_module:
                testcase_data["module_id"] = str(first_module.id)
                if match_note:
                    match_note += f"；自动选择模块: {first_module.name}"
                else:
                    match_note = f"自动选择模块: {first_module.name}"
            else:
                # 产品下无模块，创建默认模块
                first_module = Module.objects.create(
                    name="默认模块",
                    product=obj,
                    creator=user,
                    modifier=user,
                )
                testcase_data["module_id"] = str(first_module.id)
                if match_note:
                    match_note += "；自动创建默认模块"
                else:
                    match_note = "自动创建默认模块"

    # 2. 编号：如果未指定 number，自动生成唯一编号
    TestCase = _get_model("testcase")
    if TestCase and "number" not in testcase_data:
        prefix = obj.name[:4].upper() if obj.name else "TC"
        # 查找该产品下已有的同前缀编号，取最大序号
        last_tc = (
            TestCase.objects.filter(product=obj, number__startswith=prefix)
            .order_by("-number")
            .first()
        )
        if last_tc and last_tc.number:
            try:
                seq = int(last_tc.number.split("-")[-1]) + 1
            except (ValueError, IndexError):
                seq = 1
        else:
            seq = 1
        testcase_data["number"] = f"{prefix}-{seq:03d}"

    # 3. 枚举字段默认值（仅在未提供时填充）
    defaults = {
        "status": "0",  # 草稿
        "level": "2",  # P2
        "type": "0",  # 功能测试
        "stage": "0",  # 功能测试阶段
        "isauto": "N",  # 不可自动化
        "script_source": "manual",
    }
    for field, default in defaults.items():
        if field not in testcase_data:
            testcase_data[field] = default

    # 4. 需求（reqs）：M2M 字段，默认空列表
    if "reqs" not in testcase_data:
        testcase_data["reqs"] = []

    # 调用 _create_object 创建用例
    result = _create_object({"object_type": "testcase", "data": testcase_data}, user)

    # 如果有自动匹配/补全信息，追加到结果
    if match_note and isinstance(result, dict):
        result["auto_matched"] = True
        result["match_note"] = match_note

    return result
