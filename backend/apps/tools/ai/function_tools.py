# -*- coding: utf-8 -*-
"""
AI助手 Function Calling 工具实现
提供系统对象的查询、操作、分析功能
工具注册已迁移到 tool_registry.py，此文件仅保留工具实现函数

核心设计：增删改查通过序列化器（Serializer）实现，复用项目已有的验证、
外键处理、审计字段填充等逻辑，而非绕过序列化器直接操作 ORM。
"""

import json
import time
from difflib import SequenceMatcher
from django.db.models import Count, Q
from django.core.serializers.json import DjangoJSONEncoder

# 模型映射表：对象类型 -> Django 模型
MODEL_MAP = {
    # PMS - 产品管理
    "product": ("apps.pms.product.models", "Product"),
    "module": ("apps.pms.module.models", "Module"),
    "version": ("apps.pms.version.models", "Version"),
    "requirement": ("apps.pms.requirement.models", "Requirement"),
    # TMS - 测试管理
    "testcase": ("apps.tms.testcase.models", "TestCase"),
    "testplan": ("apps.tms.testplan.models", "TestPlan"),
    "testdesign": ("apps.tms.testdesign.models", "TestDesign"),
    "testreport": ("apps.tms.testreport.models", "TestReport"),
    "bug": ("apps.tms.bug.models", "Bug"),
    "job": ("apps.tms.job.models", "Job"),
    # OMS - 运维管理
    "env": ("apps.oms.env.models", "Env"),
    "host": ("apps.oms.host.models", "Host"),
    "node": ("apps.oms.node.models", "Node"),
}

# 序列化器映射表：对象类型 -> 序列化器类（用于创建/更新/详情）
SERIALIZER_MAP = {
    "product": ("apps.pms.product.serializers", "ProductSerializer"),
    "module": ("apps.pms.module.serializers", "ModuleSerializer"),
    "version": ("apps.pms.version.serializers", "VersionSerializer"),
    "requirement": (
        "apps.pms.requirement.serializers",
        "CreateUpdateRequirementSerializer",
    ),
    "testcase": ("apps.tms.testcase.serializers", "TestCaseSerializer"),
    "bug": ("apps.tms.bug.serializers", "BugSerializer"),
}

# 列表序列化器映射表：对象类型 -> 列表序列化器类（用于查询列表，避免 N+1 查询）
# 列表序列化器通常用 source 跨表读取名称，而非 SerializerMethodField 做统计
LIST_SERIALIZER_MAP = {
    "product": ("apps.pms.product.serializers", "ListProductSerializer"),
    "module": ("apps.pms.module.serializers", "ListModuleSerializer"),
    "version": ("apps.pms.version.serializers", "ListVersionSerializer"),
    "requirement": ("apps.pms.requirement.serializers", "ListRequirementSerializer"),
}

# 枚举字段映射表：对象类型 -> {字段名: 字典类型}
# 用于将查询结果中的枚举原始值富化为 {value, label} 格式
ENUM_FIELD_MAP = {
    "bug": {
        "type": "tms_bug_type",
        "status": "tms_bug_status",
        "resolved_type": "tms_bug_resolved_type",
    },
    "testcase": {
        "type": "tms_tc_type",
        "level": "tms_tc_level",
        "stage": "tms_tc_stage",
    },
    "job": {
        "status": "tms_job_status",
        "type": "tms_job_type",
    },
    "requirement": {
        "status": "pms_req_status",
        "classify": "pms_req_classify",
        "origin": "pms_req_origin",
    },
}

# 枚举值缓存：{dict_type: {value: label, ...}}
# 避免每次查询都访问数据库，TTL=300s
_enum_cache = {}
_enum_cache_time = {}
_ENUM_CACHE_TTL = 300

# 允许的 ORM 查询后缀（白名单，防止查询注入）
ALLOWED_LOOKUP_TYPES = {
    "exact", "iexact", "contains", "icontains",
    "startswith", "istartswith", "endswith", "iendswith",
    "gt", "gte", "lt", "lte", "isnull",
}


def _validate_filter_key(key: str, model) -> bool:
    """校验 filter key 是否安全：字段名必须存在于模型，查询类型必须在白名单内"""
    parts = key.split("__")
    # 最后一段可能是查询类型
    if len(parts) > 1 and parts[-1] in ALLOWED_LOOKUP_TYPES:
        field_parts = parts[:-1]
    else:
        field_parts = parts

    # 校验字段路径是否存在于模型
    valid_fields = {f.name for f in model._meta.get_fields() if hasattr(f, "column")}
    return all(p in valid_fields for p in field_parts)


def _get_enum_map(dict_type):
    """获取指定字典类型的 value→label 映射（带缓存）"""
    now = time.time()
    if (
        dict_type in _enum_cache
        and (now - _enum_cache_time.get(dict_type, 0)) < _ENUM_CACHE_TTL
    ):
        return _enum_cache[dict_type]

    from apps.sys.dict.models import DictData

    mapping = {}
    for item in DictData.objects.filter(type=dict_type).values("value", "label"):
        if item["value"] is not None:
            mapping[str(item["value"])] = item["label"] or ""
    _enum_cache[dict_type] = mapping
    _enum_cache_time[dict_type] = now
    return mapping


def _enrich_enum_fields(data, object_type):
    """
    将查询结果中的枚举字段从原始值富化为 {value, label} 格式
    data 可以是单个字典或字典列表
    """
    if not data or object_type not in ENUM_FIELD_MAP:
        return data

    field_map = ENUM_FIELD_MAP[object_type]
    # 批量获取所有需要的枚举映射
    enum_maps = {}
    for field_name, dict_type in field_map.items():
        enum_maps[field_name] = _get_enum_map(dict_type)

    is_list = isinstance(data, list)
    items = data if is_list else [data]

    for item in items:
        if not isinstance(item, dict):
            continue
        for field_name, value_map in enum_maps.items():
            if field_name not in item:
                continue
            raw_value = item[field_name]
            if raw_value is None:
                continue
            str_value = str(raw_value)
            if str_value in value_map:
                item[field_name] = {"value": str_value, "label": value_map[str_value]}

    return data


def _get_valid_values_for_errors(object_type, errors):
    """
    从序列化器错误中提取枚举字段的有效值列表
    帮助智能体在创建/更新失败时快速修正枚举值
    """
    if object_type not in ENUM_FIELD_MAP:
        return None

    field_map = ENUM_FIELD_MAP[object_type]
    valid_values = {}

    for field_name in errors:
        if field_name in field_map:
            dict_type = field_map[field_name]
            try:
                enum_map = _get_enum_map(dict_type)
                valid_values[field_name] = [
                    {"value": v, "label": l} for v, l in enum_map.items()
                ]
            except Exception:
                pass

    return valid_values if valid_values else None


def _get_error_suggestion(object_type, errors, data):
    """
    根据序列化器错误生成可操作的修复建议
    帮助智能体快速修正，避免反复试错
    """
    suggestions = []

    for field_name, error_list in errors.items():
        error_str = str(error_list)

        # FK 字段缺失的建议
        if "required" in error_str and field_name in ("module", "product"):
            if object_type == "testcase":
                if field_name == "module":
                    suggestions.append(
                        "缺少 module_id。建议使用 create_objects(mode='testcase_in_product')，"
                        "它会自动选择产品下的模块。或者先查询模块："
                        "query_objects(action='list', object_type='module', filters={'product_id': '产品ID'})"
                    )
                elif field_name == "product":
                    suggestions.append(
                        "缺少 product_id。建议使用 create_objects(mode='testcase_in_product')，"
                        "只需提供 product_name 即可自动解析。"
                    )
            else:
                suggestions.append(
                    f"缺少必填字段 {field_name}。请先查询关联对象："
                    f"query_objects(object_type='{field_name}')"
                )

        # number 字段缺失的建议
        if field_name == "number" and "required" in error_str:
            if object_type == "testcase":
                suggestions.append(
                    "缺少 number（用例编号）。建议使用 create_objects(mode='testcase_in_product')，"
                    "它会自动生成唯一编号。或者手动指定一个不重复的编号。"
                )

        # unique 约束冲突的建议
        if "unique" in error_str or "already exists" in error_str:
            suggestions.append(
                f"字段 {field_name} 的值已存在，请使用不同的值。"
                f"如果是用例编号冲突，建议使用 create_objects(mode='testcase_in_product') 自动生成编号。"
            )

    return "; ".join(suggestions) if suggestions else None


def _get_model(object_type):
    """根据对象类型获取模型类"""
    if object_type not in MODEL_MAP:
        return None
    module_path, model_name = MODEL_MAP[object_type]
    import importlib

    module = importlib.import_module(module_path)
    return getattr(module, model_name)


def _get_serializer_class(object_type):
    """根据对象类型获取序列化器类"""
    if object_type not in SERIALIZER_MAP:
        return None
    module_path, serializer_name = SERIALIZER_MAP[object_type]
    import importlib

    module = importlib.import_module(module_path)
    return getattr(module, serializer_name)


def _get_list_serializer_class(object_type):
    """根据对象类型获取列表序列化器类（避免 N+1 查询）"""
    if object_type not in LIST_SERIALIZER_MAP:
        return None
    module_path, serializer_name = LIST_SERIALIZER_MAP[object_type]
    import importlib

    module = importlib.import_module(module_path)
    return getattr(module, serializer_name)


def _make_fake_request(user):
    """
    构造一个轻量的伪 Request 对象，供序列化器访问 request.user
    CustomModelSerializer.create() 依赖 request.user 设置 creator 和 dept_belong_id
    """
    if user is None:
        return None

    class FakeRequest:
        def __init__(self, user):
            self.user = user
            self.query_params = {}
            self.data = {}

    return FakeRequest(user)


def _convert_fk_fields_for_serializer(data, model):
    """
    将 LLM 传入的外键字段转换为序列化器期望的格式

    LLM 传入：{"product_id": "uuid-string"} 或 {"product": "uuid-string"}
    序列化器期望：{"product": {"value": "uuid-string"}} 或 {"product": "uuid-string"}

    BaseNameWritableRelatedField.to_internal_value() 接受：
    - {"value": id} 字典格式
    - 直接传 id 值
    """
    converted = dict(data)
    for f in model._meta.get_fields():
        if f.is_relation and f.name in ("creator", "modifier"):
            continue

        if f.many_to_one:
            # FK 字段：product_id -> product: {"value": id}
            fk_id_name = f.name + "_id"
            if fk_id_name in converted:
                val = converted.pop(fk_id_name)
                converted[f.name] = {"value": str(val)}
            elif f.name in converted and not isinstance(converted[f.name], dict):
                val = converted[f.name]
                if val is not None:
                    converted[f.name] = {"value": str(val)}

        elif f.many_to_many and f.name in converted:
            # M2M 字段：reqs: ["uuid1", "uuid2"] -> reqs: [{"value": "uuid1"}, {"value": "uuid2"}]
            val = converted[f.name]
            if isinstance(val, list):
                converted[f.name] = [
                    {"value": str(v)} if not isinstance(v, dict) else v for v in val
                ]
    return converted


def _serialize_queryset(qs, fields=None, limit=50):
    """将查询集序列化为列表"""
    if fields:
        qs = qs.values(*fields)
    else:
        model = qs.model
        simple_fields = []
        for f in model._meta.get_fields():
            if hasattr(f, "column") and f.column and not f.is_relation:
                simple_fields.append(f.name)
            elif (
                f.is_relation
                and f.many_to_one
                and f.name != "creator"
                and f.name != "modifier"
            ):
                simple_fields.append(f.name + "_id")
        qs = qs.values(*simple_fields)
    return list(qs[:limit])


# ============ 工具实现函数 ============
# 这些函数由 ToolRegistry 注册和调用，签名为 (args, user=None) -> dict


def _query_objects_list(args, user=None):
    """查询对象列表（内部实现）"""
    object_type = args.get("object_type")
    filters = args.get("filters", {})
    fields = args.get("fields")
    limit = args.get("limit", 50)

    model = _get_model(object_type)
    if not model:
        return {
            "error": f"不支持的对象类型: {object_type}，支持的类型: {', '.join(MODEL_MAP.keys())}"
        }

    qs = model.objects.all()

    for key, value in filters.items():
        if not _validate_filter_key(key, model):
            continue  # 跳过不安全的 filter key
        if key.endswith("__icontains"):
            qs = qs.filter(**{key: value})
        elif isinstance(value, str):
            qs = qs.filter(**{f"{key}__icontains": value})
        else:
            qs = qs.filter(**{key: value})

    total = qs.count()

    # 优先使用列表序列化器输出（FK 字段返回名称，信息量更大；避免 N+1 查询）
    list_serializer_class = _get_list_serializer_class(object_type)
    if list_serializer_class and not fields:
        try:
            serializer = list_serializer_class(
                qs[:limit], many=True, request=_make_fake_request(user)
            )
            data = serializer.data
            _enrich_enum_fields(data, object_type)
            return {"total": total, "data": data, "object_type": object_type}
        except Exception:
            pass

    # 其次使用详情序列化器
    serializer_class = _get_serializer_class(object_type)
    if serializer_class and not fields:
        try:
            serializer = serializer_class(
                qs[:limit], many=True, request=_make_fake_request(user)
            )
            data = serializer.data
            _enrich_enum_fields(data, object_type)
            return {"total": total, "data": data, "object_type": object_type}
        except Exception:
            pass  # 降级到简单序列化

    # 降级：简单字段序列化
    data = _serialize_queryset(qs, fields=fields, limit=limit)
    _enrich_enum_fields(data, object_type)
    return {"total": total, "data": data, "object_type": object_type}


def _query_objects(args, user=None):
    """查询对象（列表/详情/统计），根据 action 参数分发"""
    action = args.get("action", "list")

    if action == "detail":
        return _get_object_detail(args, user)
    elif action == "count":
        return _count_objects(args, user)
    else:  # action == "list"
        return _query_objects_list(args, user)


def _get_object_detail(args, user=None):
    """获取对象详情"""
    object_type = args.get("object_type")
    object_id = args.get("object_id")

    model = _get_model(object_type)
    if not model:
        return {"error": f"不支持的对象类型: {object_type}"}

    try:
        obj = model.objects.get(id=object_id)
    except model.DoesNotExist:
        return {"error": f"未找到 {object_type} 对象: {object_id}"}
    except Exception:
        return {"error": f"无效的ID格式: {object_id}"}

    # 优先使用序列化器输出（格式与前端一致）
    serializer_class = _get_serializer_class(object_type)
    if serializer_class:
        try:
            serializer = serializer_class(obj, request=_make_fake_request(user))
            data = serializer.data
            _enrich_enum_fields(data, object_type)
            return {"data": data, "object_type": object_type}
        except Exception:
            pass  # 降级到手动序列化

    # 降级：手动序列化
    result = {}
    for f in obj._meta.get_fields():
        try:
            if f.is_relation and f.many_to_many:
                result[f.name] = list(getattr(obj, f.name).values_list("id", flat=True))
            elif f.is_relation and f.many_to_one:
                fk_val = getattr(obj, f.name + "_id", None)
                result[f.name + "_id"] = str(fk_val) if fk_val else None
            elif f.is_relation and f.one_to_one:
                result[f.name + "_id"] = getattr(obj, f.name + "_id", None)
            elif hasattr(f, "column") and f.column:
                val = getattr(obj, f.name)
                if hasattr(val, "isoformat"):
                    val = val.isoformat()
                elif isinstance(val, (dict, list)):
                    val = val
                result[f.name] = val
        except Exception:
            pass

    _enrich_enum_fields(result, object_type)
    return {"data": result, "object_type": object_type}


def _create_object(args, user=None):
    """创建对象（通过序列化器，复用验证、FK处理、审计字段）"""
    object_type = args.get("object_type")
    data = args.get("data", {})

    model = _get_model(object_type)
    if not model:
        return {"error": f"不支持的对象类型: {object_type}"}

    # 优先使用序列化器创建
    serializer_class = _get_serializer_class(object_type)
    if serializer_class:
        converted_data = _convert_fk_fields_for_serializer(data, model)
        serializer = serializer_class(
            data=converted_data, request=_make_fake_request(user)
        )
        if serializer.is_valid():
            obj = serializer.save()
            return {
                "msg": f"创建 {object_type} 成功",
                "id": str(obj.id),
                "name": getattr(obj, "name", ""),
            }
        else:
            result = {"error": f"创建失败: {serializer.errors}"}
            # 附加枚举字段的有效值列表，帮助智能体自我修正
            valid_values = _get_valid_values_for_errors(object_type, serializer.errors)
            if valid_values:
                result["valid_values"] = valid_values
            # 附加可操作的修复建议
            suggestion = _get_error_suggestion(object_type, serializer.errors, data)
            if suggestion:
                result["suggestion"] = suggestion
            return result

    # 降级：直接 ORM 创建（无序列化器的对象类型）
    # 基本校验：检查必填字段和无效字段
    model_fields = {f.name for f in model._meta.get_fields() if hasattr(f, "column")}
    invalid_fields = [k for k in data if k not in model_fields]
    if invalid_fields:
        return {"error": f"无效字段: {', '.join(invalid_fields)}"}

    required_fields = [
        f.name for f in model._meta.get_fields()
        if hasattr(f, "column") and not f.blank and not f.null
        and not getattr(f, 'has_default', lambda: False)()
        and f.name not in ("id", "creator", "modifier", "dept_belong_id",
                           "create_time", "update_time")
    ]
    missing_fields = [f for f in required_fields if f not in data]
    if missing_fields:
        return {"error": f"缺少必填字段: {', '.join(missing_fields)}"}

    for f in model._meta.get_fields():
        if f.is_relation and f.many_to_one and f.name not in ("creator", "modifier"):
            fk_id_name = f.name + "_id"
            if f.name in data and fk_id_name not in data:
                data[fk_id_name] = data.pop(f.name)

    try:
        obj = model.objects.create(**data)
        if user:
            obj.creator = user
            obj.save(update_fields=["creator"])
        return {
            "msg": f"创建 {object_type} 成功",
            "id": str(obj.id),
            "name": getattr(obj, "name", ""),
        }
    except Exception as e:
        return {"error": f"创建失败: {str(e)}"}


def _update_object(args, user=None):
    """更新对象（通过序列化器，复用验证、FK处理）"""
    object_type = args.get("object_type")
    object_id = args.get("object_id")
    data = args.get("data", {})

    model = _get_model(object_type)
    if not model:
        return {"error": f"不支持的对象类型: {object_type}"}

    try:
        obj = model.objects.get(id=object_id)
    except model.DoesNotExist:
        return {"error": f"未找到 {object_type} 对象: {object_id}"}

    # 优先使用序列化器更新
    serializer_class = _get_serializer_class(object_type)
    if serializer_class:
        converted_data = _convert_fk_fields_for_serializer(data, model)
        serializer = serializer_class(
            obj, data=converted_data, partial=True, request=_make_fake_request(user)
        )
        if serializer.is_valid():
            serializer.save()
            return {"msg": f"更新 {object_type} 成功", "id": str(obj.id)}
        else:
            result = {"error": f"更新失败: {serializer.errors}"}
            valid_values = _get_valid_values_for_errors(object_type, serializer.errors)
            if valid_values:
                result["valid_values"] = valid_values
            return result

    # 降级：直接 ORM 更新
    # 基本校验：检查无效字段
    model_fields = {f.name for f in model._meta.get_fields() if hasattr(f, "column")}
    invalid_fields = [k for k in data if k not in model_fields]
    if invalid_fields:
        return {"error": f"无效字段: {', '.join(invalid_fields)}"}

    for f in model._meta.get_fields():
        if f.is_relation and f.many_to_one and f.name not in ("creator", "modifier"):
            fk_id_name = f.name + "_id"
            if f.name in data and fk_id_name not in data:
                data[fk_id_name] = data.pop(f.name)

    for key, value in data.items():
        setattr(obj, key, value)

    try:
        obj.save()
        return {"msg": f"更新 {object_type} 成功", "id": str(obj.id)}
    except Exception as e:
        return {"error": f"更新失败: {str(e)}"}


def _delete_object(args, user=None):
    """删除对象"""
    object_type = args.get("object_type")
    object_id = args.get("object_id")

    model = _get_model(object_type)
    if not model:
        return {"error": f"不支持的对象类型: {object_type}"}

    try:
        obj = model.objects.get(id=object_id)
        obj.delete()
        return {"msg": f"删除 {object_type} 成功"}
    except model.DoesNotExist:
        return {"error": f"未找到 {object_type} 对象: {object_id}"}


def _analyze_data(args, user=None):
    """分析数据统计（通用统计 + 需求质量/覆盖率分析）"""
    analysis_type = args.get("analysis_type", "statistics")

    # 需求质量分析
    if analysis_type == "requirement_quality":
        from .requirement_tools import _check_requirement_quality
        return _check_requirement_quality(args, user)

    # 需求覆盖率分析
    if analysis_type == "requirement_coverage":
        from .requirement_tools import _analyze_requirement_coverage
        return _analyze_requirement_coverage(args, user)

    # 默认：通用统计分析
    object_type = args.get("object_type")
    group_by = args.get("group_by")
    filters = args.get("filters", {})

    model = _get_model(object_type)
    if not model:
        return {"error": f"不支持的对象类型: {object_type}"}

    valid_fields = [f.name for f in model._meta.get_fields() if hasattr(f, "column")]
    if group_by not in valid_fields:
        return {
            "error": f"字段 '{group_by}' 不存在于 {object_type}，可用字段: {', '.join(valid_fields)}"
        }

    qs = model.objects.all()
    for key, value in filters.items():
        if not _validate_filter_key(key, model):
            continue  # 跳过不安全的 filter key
        if isinstance(value, str):
            qs = qs.filter(**{f"{key}__icontains": value})
        else:
            qs = qs.filter(**{key: value})

    result = list(qs.values(group_by).annotate(count=Count("id")).order_by("-count"))
    total = qs.count()

    return {
        "object_type": object_type,
        "group_by": group_by,
        "total": total,
        "distribution": result,
    }


def _count_objects(args, user=None):
    """统计对象数量"""
    object_type = args.get("object_type")
    filters = args.get("filters", {})

    model = _get_model(object_type)
    if not model:
        return {"error": f"不支持的对象类型: {object_type}"}

    qs = model.objects.all()
    for key, value in filters.items():
        if not _validate_filter_key(key, model):
            continue  # 跳过不安全的 filter key
        if isinstance(value, str):
            qs = qs.filter(**{f"{key}__icontains": value})
        else:
            qs = qs.filter(**{key: value})

    return {"object_type": object_type, "count": qs.count()}


def _smart_create(args, user=None):
    """
    智能创建对象：自动通过名称查询关联对象获取ID，然后创建对象
    适用于用户指定了产品名称等关联信息的场景，可一次调用完成创建
    """
    object_type = args.get("object_type")
    data = args.get("data", {})
    relation_queries = args.get("relation_queries", {})
    auto_match_notes = []

    for field_name, search_value in relation_queries.items():
        # field_name 如 "product_name" -> 推断关联类型 "product"
        related_type = field_name.replace("_name", "").replace("_id", "")
        if related_type in MODEL_MAP:
            model = _get_model(related_type)

            # 1. 优先精确匹配
            exact_objs = list(model.objects.filter(name__exact=search_value)[:5])
            if len(exact_objs) == 1:
                data[f"{related_type}_id"] = str(exact_objs[0].id)
                continue

            # 2. 精确匹配失败，回退到模糊匹配
            objs = list(model.objects.filter(name__icontains=search_value)[:5])
            if not objs:
                return {"error": f"未找到关联对象: {field_name}={search_value}"}

            if len(objs) == 1:
                data[f"{related_type}_id"] = str(objs[0].id)
                continue

            # 3. 多个模糊匹配时，按名称相似度自动选择最佳匹配
            best_obj = max(
                objs,
                key=lambda o: SequenceMatcher(
                    None, search_value.lower(), o.name.lower()
                ).ratio(),
            )
            data[f"{related_type}_id"] = str(best_obj.id)
            auto_match_notes.append(f"自动选择了最相似的匹配: {best_obj.name}")

    # testcase 专用：自动补全 module 和 number
    if object_type == "testcase":
        _auto_fill_testcase_fields(data, auto_match_notes)

    result = _create_object({"object_type": object_type, "data": data}, user)

    # 如果有自动匹配的情况，在结果中添加标记
    if auto_match_notes:
        if isinstance(result, dict):
            result["auto_matched"] = True
            result["match_note"] = "; ".join(auto_match_notes)

    return result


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
                from django.db import transaction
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


def _create_objects(args, user=None):
    """创建对象（简单/智能/产品内创建用例），根据 mode 参数分发"""
    mode = args.get("mode", "simple")

    if mode == "smart":
        return _smart_create(args, user)
    elif mode == "testcase_in_product":
        return _create_testcase_in_product(args, user)
    else:  # mode == "simple"
        return _create_object(args, user)


def _batch_create(args, user=None):
    """
    批量创建同类型对象
    适用于用户需要一次性创建多个对象的场景
    """
    object_type = args.get("object_type")
    items = args.get("items", [])

    if not object_type:
        return {"error": "缺少 object_type 参数"}
    if not items or not isinstance(items, list):
        return {"error": "缺少 items 参数或格式不正确（应为数组）"}
    if len(items) > 20:
        return {"error": "单次批量创建最多支持 20 个对象"}

    results = []
    errors = []

    for i, item_data in enumerate(items):
        result = _create_object({"object_type": object_type, "data": item_data}, user)
        if isinstance(result, dict) and "error" in result:
            errors.append({"index": i, "data": item_data, "error": result["error"]})
        else:
            results.append(result)

    response = {
        "msg": f"批量创建 {object_type} 完成",
        "success_count": len(results),
        "fail_count": len(errors),
    }
    if results:
        response["created"] = results
    if errors:
        response["errors"] = errors

    return response


# ============ 向后兼容 ============
# 保留旧的 TOOLS_DEFINITION 和 execute_tool 以确保向后兼容
# 新代码应使用 tool_registry.py 中的 ToolRegistry

TOOLS_DEFINITION = [
    {
        "type": "function",
        "function": {
            "name": "query_objects",
            "description": "查询系统对象。通过 action 参数选择操作：list（查询列表，默认）、detail（获取详情，需提供 object_id）、count（统计数量）。可查询的对象类型：product、module、version、requirement、testcase、testplan、testdesign、testreport、bug、job、env、host、node。",
            "parameters": {
                "type": "object",
                "properties": {
                    "action": {
                        "type": "string",
                        "enum": ["list", "detail", "count"],
                        "description": "操作类型：list=查询列表（默认），detail=获取详情，count=统计数量"
                    },
                    "object_type": {
                        "type": "string",
                        "description": "对象类型，如 testcase、bug、product 等"
                    },
                    "object_id": {
                        "type": "string",
                        "description": "对象UUID（action=detail 时必填）"
                    },
                    "filters": {
                        "type": "object",
                        "description": "过滤条件，键为字段名，值为过滤值",
                        "additionalProperties": True,
                    },
                    "fields": {
                        "type": "array",
                        "items": {"type": "string"},
                        "description": "需要返回的字段列表（action=list 时可选）"
                    },
                    "limit": {
                        "type": "integer",
                        "description": "返回数量限制，默认50（action=list 时有效）",
                        "default": 50,
                    },
                },
                "required": ["object_type"],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "create_objects",
            "description": "创建系统对象（统一入口）。通过 mode 参数选择创建模式：simple（简单创建）、smart（智能创建，自动解析关联对象名称）、testcase_in_product（在产品下创建用例，最推荐）。",
            "parameters": {
                "type": "object",
                "properties": {
                    "mode": {
                        "type": "string",
                        "enum": ["simple", "smart", "testcase_in_product"],
                        "description": "创建模式：simple=简单创建（默认），smart=智能创建，testcase_in_product=在产品下创建用例"
                    },
                    "object_type": {
                        "type": "string",
                        "description": "对象类型（mode=simple/smart 时必填）"
                    },
                    "data": {
                        "type": "object",
                        "description": "对象数据（mode=simple/smart 时使用）",
                        "additionalProperties": True,
                    },
                    "relation_queries": {
                        "type": "object",
                        "description": "关联对象查询（mode=smart 时使用）",
                        "additionalProperties": True,
                    },
                    "product_name": {
                        "type": "string",
                        "description": "产品名称（mode=testcase_in_product 时必填）"
                    },
                    "module_name": {
                        "type": "string",
                        "description": "模块名称（mode=testcase_in_product 时可选）"
                    },
                    "testcase_data": {
                        "type": "object",
                        "description": "用例数据（mode=testcase_in_product 时必填）",
                        "additionalProperties": True,
                    },
                },
                "required": ["mode"],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "batch_create",
            "description": "批量创建同类型对象。当用户需要一次性创建多个对象时使用此工具。",
            "parameters": {
                "type": "object",
                "properties": {
                    "object_type": {
                        "type": "string",
                        "description": "对象类型（如 testcase, bug, requirement 等）",
                    },
                    "items": {
                        "type": "array",
                        "items": {"type": "object"},
                        "description": "要创建的对象数据列表",
                    },
                },
                "required": ["object_type", "items"],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "update_object",
            "description": "更新系统对象。注意：不能用于修改缺陷/需求的 status 字段，状态变更需使用 transition_bug_status 或 transition_requirement_status。",
            "parameters": {
                "type": "object",
                "properties": {
                    "object_type": {"type": "string", "description": "对象类型"},
                    "object_id": {"type": "string", "description": "对象的UUID"},
                    "data": {
                        "type": "object",
                        "description": "需要更新的字段数据",
                        "additionalProperties": True,
                    },
                },
                "required": ["object_type", "object_id", "data"],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "delete_object",
            "description": "删除系统对象。此操作不可逆，请谨慎使用。",
            "parameters": {
                "type": "object",
                "properties": {
                    "object_type": {"type": "string", "description": "对象类型"},
                    "object_id": {"type": "string", "description": "对象的UUID"},
                },
                "required": ["object_type", "object_id"],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "analyze_data",
            "description": "数据分析（统一入口）。通过 analysis_type 参数选择分析类型：statistics（通用统计）、requirement_quality（需求质量评估）、requirement_coverage（需求覆盖率分析）。",
            "parameters": {
                "type": "object",
                "properties": {
                    "analysis_type": {
                        "type": "string",
                        "enum": ["statistics", "requirement_quality", "requirement_coverage"],
                        "description": "分析类型：statistics=通用统计（默认），requirement_quality=需求质量评估，requirement_coverage=需求覆盖率分析"
                    },
                    "object_type": {
                        "type": "string",
                        "description": "对象类型（analysis_type=statistics 时必填）"
                    },
                    "group_by": {
                        "type": "string",
                        "description": "按哪个字段分组统计（analysis_type=statistics 时必填）"
                    },
                    "filters": {
                        "type": "object",
                        "description": "过滤条件",
                        "additionalProperties": True,
                    },
                    "requirement_id": {
                        "type": "string",
                        "description": "需求UUID（analysis_type=requirement_quality 时必填）"
                    },
                    "include_duplicates": {
                        "type": "boolean",
                        "description": "是否包含重复检测（analysis_type=requirement_quality 时可选）"
                    },
                    "similarity_threshold": {
                        "type": "number",
                        "description": "重复检测相似度阈值（0-1，默认0.7）",
                        "default": 0.7,
                    },
                    "product_id": {
                        "type": "string",
                        "description": "产品UUID（analysis_type=requirement_coverage 时必填）"
                    },
                    "requirement_ids": {
                        "type": "array",
                        "items": {"type": "string"},
                        "description": "需求UUID列表（analysis_type=requirement_coverage 时可选）"
                    },
                },
                "required": [],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "discover_implicit_requirements",
            "description": "从显式需求中挖掘隐含需求上下文。返回需求原始数据和辅助上下文提示。",
            "parameters": {
                "type": "object",
                "properties": {
                    "requirement_id": {
                        "type": "string",
                        "description": "需求的UUID"
                    }
                },
                "required": ["requirement_id"],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "transition_bug_status",
            "description": "缺陷状态流转。通过 action 参数选择操作：transition（执行状态流转）、get_available（查看可用转换）。",
            "parameters": {
                "type": "object",
                "properties": {
                    "action": {
                        "type": "string",
                        "enum": ["transition", "get_available"],
                        "description": "操作类型：transition=执行状态流转（默认），get_available=查看可用转换"
                    },
                    "bug_id": {
                        "type": "string",
                        "description": "缺陷的UUID"
                    },
                    "target_status": {
                        "type": "string",
                        "description": "目标状态（action=transition 时必填）"
                    },
                    "remark": {
                        "type": "string",
                        "description": "操作备注（action=transition 时可选）"
                    },
                },
                "required": ["bug_id"],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "transition_requirement_status",
            "description": "需求状态流转。通过 action 参数选择操作：transition（执行状态流转）、get_available（查看可用转换）。",
            "parameters": {
                "type": "object",
                "properties": {
                    "action": {
                        "type": "string",
                        "enum": ["transition", "get_available"],
                        "description": "操作类型：transition=执行状态流转（默认），get_available=查看可用转换"
                    },
                    "requirement_id": {
                        "type": "string",
                        "description": "需求的UUID"
                    },
                    "target_status": {
                        "type": "string",
                        "description": "目标状态（action=transition 时必填）"
                    },
                    "remark": {
                        "type": "string",
                        "description": "操作备注（action=transition 时可选）"
                    },
                },
                "required": ["requirement_id"],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "get_schema",
            "description": "查询对象字段结构和枚举选项。设置 include_enums=true 同时获取枚举选项。",
            "parameters": {
                "type": "object",
                "properties": {
                    "object_type": {
                        "type": "string",
                        "description": "对象类型，如 bug、testcase、requirement 等"
                    },
                    "include_enums": {
                        "type": "boolean",
                        "description": "是否在字段结构中包含枚举选项，默认 false"
                    },
                    "dict_type": {
                        "type": "string",
                        "description": "字典类型标识，如 tms_bug_status、tms_tc_type 等"
                    },
                    "field_name": {
                        "type": "string",
                        "description": "字段名（与 object_type 配合查询枚举）"
                    },
                },
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "execute_test_job",
            "description": "测试执行（统一入口）。通过 action 参数选择操作：run（触发测试执行）、get_result（查询执行结果）。",
            "parameters": {
                "type": "object",
                "properties": {
                    "action": {
                        "type": "string",
                        "enum": ["run", "get_result"],
                        "description": "操作类型：run=触发测试执行（默认），get_result=查询执行结果"
                    },
                    "job_id": {
                        "type": "string",
                        "description": "执行任务的UUID"
                    },
                    "execution_id": {
                        "type": "string",
                        "description": "执行记录UUID（action=get_result 时可选）"
                    },
                },
                "required": ["job_id"],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "search_knowledge_base",
            "description": "搜索知识库，查找与查询相关的文档内容。",
            "parameters": {
                "type": "object",
                "properties": {
                    "query": {
                        "type": "string",
                        "description": "搜索查询内容"
                    },
                    "knowledge_base_id": {
                        "type": "string",
                        "description": "指定知识库ID（可选）"
                    },
                },
                "required": ["query"],
            },
        },
    },
    {
        "type": "function",
        "function": {
            "name": "generate_and_validate_script",
            "description": "生成测试脚本并自动质量检查，合格后回填到用例。",
            "parameters": {
                "type": "object",
                "properties": {
                    "testcase_id": {
                        "type": "integer",
                        "description": "用例ID",
                    },
                    "framework_type": {
                        "type": "string",
                        "description": "框架类型: pytest/playwright",
                    },
                    "auto_save_threshold": {
                        "type": "integer",
                        "description": "自动保存阈值(0-100)，默认60",
                    },
                },
                "required": ["testcase_id"],
            },
        },
    },
]


def execute_tool(tool_name, arguments, user=None):
    """执行工具调用（向后兼容，新代码应使用 ToolRegistry.execute_tool）"""
    from .requirement_tools import _discover_implicit_requirements
    from .schema_tools import _get_schema
    from .business_tools import (
        _transition_bug_status, _transition_requirement_status,
        _execute_test_job,
    )

    handlers = {
        "query_objects": _query_objects,
        "create_objects": _create_objects,
        "batch_create": _batch_create,
        "update_object": _update_object,
        "delete_object": _delete_object,
        "analyze_data": _analyze_data,
        "discover_implicit_requirements": _discover_implicit_requirements,
        "transition_bug_status": _transition_bug_status,
        "transition_requirement_status": _transition_requirement_status,
        "get_schema": _get_schema,
        "execute_test_job": _execute_test_job,
        "search_knowledge_base": None,  # 异步工具，需通过 ToolRegistry 调用
        "generate_and_validate_script": None,  # 同上
    }
    handler = handlers.get(tool_name)
    if handler:
        try:
            return handler(arguments, user)
        except Exception as e:
            return {"error": str(e)}
    return {"error": f"未知工具: {tool_name}（请使用 ToolRegistry 执行异步工具）"}
