# -*- coding: utf-8 -*-
"""
动态发现工具
提供对象字段结构查询和枚举选项查询功能
让智能体在操作不熟悉的对象前能主动获取字段信息和枚举值
"""

import logging

from .function_tools import MODEL_MAP, ENUM_FIELD_MAP, _get_enum_map

logger = logging.getLogger(__name__)


def _get_object_schema(args, user=None):
    """
    查询对象类型的字段结构
    返回字段名称、类型、是否必填、外键指向、枚举字典类型等信息
    """
    object_type = args.get("object_type")

    if object_type not in MODEL_MAP:
        return {
            "error": f"不支持的对象类型: {object_type}，支持的类型: {', '.join(MODEL_MAP.keys())}"
        }

    model = _import_model(object_type)
    if not model:
        return {"error": f"无法加载模型: {object_type}"}

    fields_info = []
    enum_fields = ENUM_FIELD_MAP.get(object_type, {})

    for f in model._meta.get_fields():
        field_info = {"name": f.name}

        # 跳过内部字段
        if f.name in ("creator", "modifier", "dept_belong_id"):
            continue

        # 字段类型
        if f.many_to_many:
            field_info["type"] = "ManyToManyField"
            field_info["related_model"] = _get_model_name(f.related_model)
        elif f.many_to_one:
            field_info["type"] = "ForeignKey"
            field_info["related_model"] = _get_model_name(f.related_model)
            field_info["name"] = f.name + "_id"
            field_info["display_name"] = f.name
        elif f.one_to_one:
            field_info["type"] = "OneToOneField"
            field_info["related_model"] = _get_model_name(f.related_model)
        elif hasattr(f, "column") and f.column:
            field_info["type"] = type(f).__name__
        else:
            continue

        # 是否必填
        if hasattr(f, "blank"):
            field_info["required"] = not f.blank and not f.null
        elif hasattr(f, "null"):
            field_info["required"] = not f.null

        # verbose_name
        if hasattr(f, "verbose_name") and f.verbose_name:
            field_info["verbose_name"] = str(f.verbose_name)

        # 枚举字典类型
        original_name = f.name
        if original_name in enum_fields:
            field_info["enum_dict_type"] = enum_fields[original_name]
            # 获取枚举选项
            try:
                enum_map = _get_enum_map(enum_fields[original_name])
                field_info["enum_options"] = [
                    {"value": v, "label": l} for v, l in enum_map.items()
                ]
            except Exception:
                pass

        # max_length
        if hasattr(f, "max_length") and f.max_length:
            field_info["max_length"] = f.max_length

        # choices
        if hasattr(f, "choices") and f.choices:
            field_info["choices"] = [{"value": c[0], "label": c[1]} for c in f.choices]

        fields_info.append(field_info)

    return {
        "object_type": object_type,
        "model_name": model.__name__,
        "fields": fields_info,
    }


def _get_enum_options(args, user=None):
    """
    获取枚举选项列表
    支持通过 dict_type 或 object_type+field_name 查询
    """
    dict_type = args.get("dict_type")
    object_type = args.get("object_type")
    field_name = args.get("field_name")

    # 如果指定了 object_type + field_name，查找对应的 dict_type
    if not dict_type and object_type and field_name:
        enum_fields = ENUM_FIELD_MAP.get(object_type, {})
        dict_type = enum_fields.get(field_name)
        if not dict_type:
            return {
                "error": f"对象类型 '{object_type}' 的字段 '{field_name}' 没有枚举映射，"
                         f"可用枚举字段: {', '.join(enum_fields.keys()) if enum_fields else '无'}"
            }

    if not dict_type:
        return {"error": "请提供 dict_type 或 object_type+field_name 参数"}

    try:
        enum_map = _get_enum_map(dict_type)
    except Exception as e:
        return {"error": f"查询枚举选项失败: {str(e)}"}

    options = [{"value": v, "label": l} for v, l in enum_map.items()]

    return {
        "dict_type": dict_type,
        "options": options,
        "total": len(options),
    }


def _get_schema(args, user=None):
    """
    统一查询对象字段结构和枚举选项
    - 提供 object_type 时返回字段结构；include_enums=true 时同时包含枚举选项
    - 仅提供 dict_type 或 object_type+field_name 时，返回枚举选项
    """
    object_type = args.get("object_type")
    include_enums = args.get("include_enums", False)
    dict_type = args.get("dict_type")
    field_name = args.get("field_name")

    # 仅查询枚举选项的情况：没有 object_type 用于 schema，但有 dict_type 或 object_type+field_name
    has_enum_lookup = bool(dict_type) or (bool(object_type) and bool(field_name))
    if not object_type and has_enum_lookup:
        enum_args = {"dict_type": dict_type, "object_type": object_type, "field_name": field_name}
        return _get_enum_options(enum_args, user=user)

    # 有 object_type，获取 schema
    if not object_type:
        return {"error": "请提供 object_type（查询字段结构）或 dict_type / object_type+field_name（查询枚举选项）"}

    schema_result = _get_object_schema({"object_type": object_type}, user=user)

    # 如果 _get_object_schema 返回错误，直接返回
    if "error" in schema_result:
        return schema_result

    # 如果 include_enums=true，为所有枚举字段补充完整的枚举选项
    if include_enums:
        enum_fields = ENUM_FIELD_MAP.get(object_type, {})
        for field_info in schema_result.get("fields", []):
            field_name_key = field_info.get("name", "")
            # ForeignKey 字段名带 _id 后缀，需要还原
            original_name = field_name_key.rstrip("_id") if field_info.get("type") == "ForeignKey" else field_name_key
            if original_name in enum_fields and "enum_options" not in field_info:
                try:
                    enum_map = _get_enum_map(enum_fields[original_name])
                    field_info["enum_options"] = [
                        {"value": v, "label": l} for v, l in enum_map.items()
                    ]
                except Exception:
                    pass

    # 如果同时指定了 dict_type 或 field_name，额外附加枚举查询结果
    if dict_type or field_name:
        enum_args = {"dict_type": dict_type, "object_type": object_type, "field_name": field_name}
        enum_result = _get_enum_options(enum_args, user=user)
        if "error" not in enum_result:
            schema_result["enum_detail"] = enum_result

    return schema_result


def _import_model(object_type):
    """根据对象类型导入模型类"""
    module_path, model_name = MODEL_MAP[object_type]
    import importlib
    try:
        module = importlib.import_module(module_path)
        return getattr(module, model_name)
    except Exception as e:
        logger.error(f"导入模型失败: {object_type}, {e}")
        return None


def _get_model_name(model_class):
    """获取模型类的可读名称"""
    if model_class is None:
        return None
    try:
        app_label = model_class._meta.app_label
        model_name = model_class.__name__
        return f"{app_label}.{model_name}"
    except Exception:
        return str(model_class)
