# -*- coding: utf-8 -*-
"""
OpenAPI Schema 转文本 + 知识库摄入
将 drf_spectacular 生成的 OpenAPI 3.0 Schema 转换为可读的 Markdown 文本，
按端点分块导入知识库，便于 RAG 精准检索。
"""

import json
import logging
from typing import List, Optional

from django.conf import settings

logger = logging.getLogger(__name__)

# 知识库默认名称
API_DOCS_KB_NAME = "API 文档"


def get_openapi_schema() -> dict:
    """获取当前项目的 OpenAPI Schema（不走 HTTP，直接调用 generator）"""
    from core.schema import CustomSchemaGenerator

    generator = CustomSchemaGenerator()
    schema = generator.get_schema(public=True)
    return schema


def schema_to_endpoint_docs(schema: dict) -> List[dict]:
    """
    将 OpenAPI Schema 转换为按端点分块的文档列表

    Returns:
        List[dict]: [{"title": "POST /api/xxx/", "content": "markdown text", "tag": "tag_name"}, ...]
    """
    docs = []
    paths = schema.get("paths", {})
    components = schema.get("components", {})

    for path, path_item in paths.items():
        for method in ("get", "post", "put", "patch", "delete"):
            if method not in path_item:
                continue

            operation = path_item[method]
            doc = _build_endpoint_doc(method.upper(), path, operation, components)
            if doc:
                docs.append(doc)

    return docs


def _build_endpoint_doc(method: str, path: str, operation: dict, components: dict) -> Optional[dict]:
    """将单个 API 端点转换为 Markdown 文档"""
    parts = []
    title = f"{method} {path}"

    # 摘要和描述
    summary = operation.get("summary", "")
    description = operation.get("description", "")

    if summary:
        parts.append(f"## {title}\n")
        parts.append(f"{summary}\n")
    else:
        parts.append(f"## {title}\n")

    if description:
        parts.append(f"\n{description}\n")

    # Tags
    tags = operation.get("tags", [])
    tag = tags[0] if tags else "default"

    # 请求参数
    parameters = operation.get("parameters", [])
    if parameters:
        parts.append("\n**请求参数：**\n")
        for param in parameters:
            name = param.get("name", "")
            location = param.get("in", "")
            required = "必填" if param.get("required") else "可选"
            schema_info = param.get("schema", {})
            param_type = schema_info.get("type", "")
            param_desc = param.get("description", "")
            enum_values = schema_info.get("enum")
            type_str = param_type
            if enum_values:
                type_str += f"，可选值: {', '.join(str(v) for v in enum_values)}"
            parts.append(f"- {name} ({location}, {type_str}, {required}): {param_desc}")

    # 请求体
    request_body = operation.get("requestBody")
    if request_body:
        parts.append("\n**请求体：**\n")
        content = request_body.get("content", {})
        for content_type, content_schema in content.items():
            schema_ref = content_schema.get("schema", {})
            parts.append(f"- Content-Type: {content_type}")
            _resolve_schema_parts(schema_ref, components, parts, indent="  ")

    # 响应
    responses = operation.get("responses", {})
    if responses:
        parts.append("\n**响应：**\n")
        for status_code, response_info in responses.items():
            resp_desc = response_info.get("description", "")
            parts.append(f"- {status_code}: {resp_desc}")
            resp_content = response_info.get("content", {})
            for ct, ct_schema in resp_content.items():
                schema_ref = ct_schema.get("schema", {})
                if schema_ref:
                    parts.append(f"  - Content-Type: {ct}")
                    _resolve_schema_parts(schema_ref, components, parts, indent="    ")

    content = "\n".join(parts)
    return {"title": title, "content": content, "tag": tag}


def _resolve_schema_parts(schema: dict, components: dict, parts: list, indent: str = ""):
    """递归解析 schema，输出字段列表"""
    # 处理 $ref 引用
    if "$ref" in schema:
        ref_path = schema["$ref"]
        resolved = _resolve_ref(ref_path, components)
        if resolved:
            _resolve_schema_parts(resolved, components, parts, indent)
        return

    # 处理 allOf
    if "allOf" in schema:
        for sub_schema in schema["allOf"]:
            _resolve_schema_parts(sub_schema, components, parts, indent)
        return

    # 处理 properties
    properties = schema.get("properties", {})
    required_fields = schema.get("required", [])

    for field_name, field_schema in properties.items():
        field_type = field_schema.get("type", "object")
        field_desc = field_schema.get("description", "")
        is_required = "必填" if field_name in required_fields else "可选"
        enum_values = field_schema.get("enum")
        type_str = field_type
        if enum_values:
            type_str += f"，可选值: {', '.join(str(v) for v in enum_values)}"
        if field_desc:
            parts.append(f"{indent}- {field_name} ({type_str}, {is_required}): {field_desc}")
        else:
            parts.append(f"{indent}- {field_name} ({type_str}, {is_required})")

        # 嵌套对象，只展开一层
        if field_type == "object" and "properties" in field_schema and indent.count("  ") < 2:
            _resolve_schema_parts(field_schema, components, parts, indent=indent + "  ")


def _resolve_ref(ref: str, components: dict) -> Optional[dict]:
    """解析 $ref 引用，如 #/components/schemas/XXX"""
    if not ref.startswith("#/components/"):
        return None
    parts = ref.split("/")
    if len(parts) < 4:
        return None
    section = parts[2]  # e.g. "schemas"
    name = parts[3]
    return components.get(section, {}).get(name)


async def ingest_api_docs_to_knowledge_base(
    knowledge_base_id: Optional[str] = None,
    recreate: bool = False,
) -> dict:
    """
    将 OpenAPI Schema 导入知识库

    Args:
        knowledge_base_id: 指定知识库 ID，为 None 则自动创建"API 文档"知识库
        recreate: 是否删除旧文档重新导入

    Returns:
        dict: {"knowledge_base_id": str, "document_count": int, "status": "completed"}
    """
    from apps.tools.knowledge.models import KnowledgeBase, KnowledgeDocument, AiAgentConfig, KnowledgeBaseAgent
    from .ingestion_pipeline import ingest_document

    # Step 1: 获取或创建知识库
    if knowledge_base_id:
        try:
            kb = KnowledgeBase.objects.get(id=knowledge_base_id)
        except KnowledgeBase.DoesNotExist:
            return {"error": f"知识库不存在: {knowledge_base_id}"}
    else:
        kb, created = KnowledgeBase.objects.get_or_create(
            name=API_DOCS_KB_NAME,
            defaults={
                "description": "系统 API 文档，由 OpenAPI Schema 自动生成",
                "embedding_engine": "openai",
                "embedding_model": "text-embedding-3-small",
            },
        )

    # Step 2: 如果 recreate，删除旧文档
    if recreate:
        old_docs = KnowledgeDocument.objects.filter(knowledge_base=kb, title__startswith="API:")
        for doc in old_docs:
            from .ingestion_pipeline import delete_document_from_knowledge_base
            await delete_document_from_knowledge_base(str(doc.id))
        logger.info(f"已删除 {old_docs.count()} 个旧 API 文档")

    # Step 3: 获取 Schema 并转换
    schema = get_openapi_schema()
    endpoint_docs = schema_to_endpoint_docs(schema)

    if not endpoint_docs:
        return {"error": "OpenAPI Schema 为空，没有可导入的端点"}

    # Step 4: 按端点摄入文档
    success_count = 0
    error_count = 0
    for doc_info in endpoint_docs:
        result = await ingest_document(
            knowledge_base_id=str(kb.id),
            source_type="text",
            title=f"API: {doc_info['title']}",
            text=doc_info["content"],
        )
        if "error" in result:
            logger.error(f"导入端点文档失败 {doc_info['title']}: {result['error']}")
            error_count += 1
        else:
            success_count += 1

    # Step 5: 自动绑定到所有已启用的 Agent
    enabled_agents = AiAgentConfig.objects.filter(enabled=True)
    for agent_config in enabled_agents:
        KnowledgeBaseAgent.objects.get_or_create(
            knowledge_base=kb,
            agent_config=agent_config,
            defaults={"priority": 0, "search_mode": "auto"},
        )

    logger.info(f"API 文档导入完成: {success_count} 成功, {error_count} 失败")
    return {
        "knowledge_base_id": str(kb.id),
        "knowledge_base_name": kb.name,
        "document_count": success_count,
        "error_count": error_count,
        "status": "completed",
    }
