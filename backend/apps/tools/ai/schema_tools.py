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
    按【标量字段 → 外键字段 → 多对多 → 反向关联】排序，
    确保创建对象所需的核心字段不会被截断
    """
    object_type = args.get("object_type")

    if object_type not in MODEL_MAP:
        return {
            "error": f"不支持的对象类型: {object_type}，支持的类型: {', '.join(MODEL_MAP.keys())}"
        }

    model = _import_model(object_type)
    if not model:
        return {"error": f"无法加载模型: {object_type}"}

    enum_fields = ENUM_FIELD_MAP.get(object_type, {})

    # 按类别分桶收集字段，确保重要字段排在前面
    # priority: 0=标量, 1=外键, 2=正向多对多, 3=反向关联
    buckets = {0: [], 1: [], 2: [], 3: []}

    for f in model._meta.get_fields():
        # 跳过内部审计字段（序列化器会自动处理）
        if f.name in ("creator", "modifier", "dept_belong_id"):
            continue

        field_info = {"name": f.name}
        has_column = hasattr(f, "column") and f.column

        # ===== 判断是否为反向关联 =====
        # Django 的反向关联（auto_created=True）是 Django 自动创建的，
        # 不是模型上定义的字段，创建/更新本对象时无需提供
        is_reverse = getattr(f, 'auto_created', False)

        if is_reverse:
            # 反向关联 - 简化输出，只保留基本信息
            if f.many_to_many or f.one_to_one:
                type_label = "反向ManyToManyField" if f.many_to_many else "反向OneToOneField"
                field_info["type"] = type_label
            else:
                field_info["type"] = "反向关系集合"
            field_info["related_model"] = _get_model_name(f.related_model)
            field_info["required"] = False
            field_info["note"] = "创建/更新时无需提供"
            buckets[3].append(field_info)
            continue

        # ===== 正向字段 =====
        # 字段类型 + 优先级：必填的 FK 和数据字段在最前
        if f.many_to_many:
            field_info["type"] = "ManyToManyField"
            field_info["related_model"] = _get_model_name(f.related_model)
            priority = 2
        elif f.many_to_one:
            field_info["type"] = "ForeignKey"
            field_info["related_model"] = _get_model_name(f.related_model)
            field_info["name"] = f.name + "_id"
            field_info["display_name"] = f.name
            # 外键优先级：必填>可选
            priority = 1
        elif f.one_to_one:
            field_info["type"] = "OneToOneField"
            field_info["related_model"] = _get_model_name(f.related_model)
            priority = 2
        elif has_column:
            field_info["type"] = type(f).__name__
            # 标量字段：必填的（name,desc等）优先级0，可选的后移
            priority = 0
        else:
            continue  # 跳过无法识别的字段

        # 是否必填（仅对正向字段有效）
        if hasattr(f, "blank"):
            field_info["required"] = not f.blank and not f.null
        elif hasattr(f, "null"):
            field_info["required"] = not f.null

        # verbose_name
        if hasattr(f, "verbose_name") and f.verbose_name:
            field_info["verbose_name"] = str(f.verbose_name)

        # 枚举字典类型（仅正向标量字段可能有枚举映射）
        original_name = f.name
        if original_name in enum_fields:
            field_info["enum_dict_type"] = enum_fields[original_name]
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

        buckets[priority].append(field_info)

    # 按优先级合并：标量(0) -> 外键(1) -> 多对多(2) -> 反向关联(3)
    # 并在每个优先级内将必填字段排在前面
    def _sort_bucket(bucket):
        return sorted(bucket, key=lambda f: (0 if f.get("required") else 1, f.get("display_name", f["name"])))

    # 关键优化：将 priority=0 中标量必填字段移到最前，
    # 其余可选标量字段放到 priority=1 后面（即外键后面）
    # 这样 name, desc, criteria 等必填数据字段排在外键前面
    scalar_required = [f for f in buckets[0] if f.get("required")]
    scalar_optional = [f for f in buckets[0] if not f.get("required")]

    fields_info = (
        _sort_bucket(scalar_required) +      # 先：必填标量（name, desc...）
        _sort_bucket(buckets[1]) +            # 再：外键（product_id, owner_id...）
        _sort_bucket(scalar_optional) +       # 然后：可选标量
        _sort_bucket(buckets[2]) +            # 多对多
        buckets[3]                            # 反向关联
    )

    # 在返回中增加一个摘要，帮助 AI 快速了解结构
    required_count = sum(1 for f in fields_info if f.get("required"))
    fk_count = len(buckets[1])
    enum_count = sum(1 for f in buckets[0] if f.get("enum_dict_type"))

    return {
        "object_type": object_type,
        "model_name": model.__name__,
        "summary": {
            "total_fields": len(fields_info),
            "required_fields_count": required_count,
            "foreign_key_count": fk_count,
            "enum_fields_count": enum_count,
            "reverse_relations_count": len(buckets[3]),
        },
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
