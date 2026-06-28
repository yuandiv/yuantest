# -*- coding: utf-8 -*-
"""
AI 助手服务层
统一入口，调用 AgentService 进行智能体对话
"""

import json
from asgiref.sync import sync_to_async
from .agent_service import get_agent_service
from .utils import sse_format


async def call_agent_stream(agent_id, messages, config, user=None, cancel_event=None, conversation_id=None):
    """
    调用智能体进行流式对话（LangGraph 驱动）

    Args:
        agent_id: 智能体唯一ID（UUID）
        messages: 消息列表
        config: LLM 配置
        user: 当前用户
        cancel_event: 取消事件，用于中断 Agent Loop
        conversation_id: 对话ID，用于 LangGraph 状态持久化（thread_id）

    Yields:
        str: SSE 格式的事件字符串
    """
    if not config.get("api_key"):
        yield sse_format({"type": "error", "content": "未配置 API Key，请在设置中配置"})
        return

    # 注入 conversation_id 到 config，供 LangGraph checkpointer 作为 thread_id
    # 实现状态持久化与中断恢复
    if conversation_id:
        config["conversation_id"] = str(conversation_id)

    agent_service = get_agent_service()
    agent = await agent_service.get_agent(agent_id, config)

    # 设置取消事件
    if cancel_event:
        agent._cancel_event = cancel_event

    # 知识库上下文检索：只有智能体关联了知识库时才检索
    try:
        # 先快速检查是否有知识库绑定，避免不必要的查询
        from apps.tools.knowledge.models import KnowledgeBaseAgent
        has_kb = await KnowledgeBaseAgent.objects.filter(
            agent_config__agent_id=agent_id
        ).aexists()
        if has_kb:
            from apps.tools.knowledge.services.retrieval_service import retrieval_service
            from .models import AiAgentConfig
            _kb_agent_config = await AiAgentConfig.objects.filter(agent_id=agent_id).afirst()
            if _kb_agent_config:
                kb_results = await retrieval_service.search_for_agent(
                    query=messages[-1].get("content", "") if messages else "",
                    agent_config=_kb_agent_config,
                    user=user,
                )
                if kb_results:
                    kb_context = retrieval_service.format_context(kb_results)
                    config["knowledge_context"] = kb_context
                    # 通知前端知识库检索结果（P1 增强：含检索方法信息）
                    yield sse_format({
                        "type": "knowledge_retrieval",
                        "total": len(kb_results),
                        "retrieval_method": "hybrid",  # P1: 混合检索(向量+BM25+Rerank)
                        "sources": [
                            {
                                "title": r.get("metadata", {}).get("title", "未知来源"),
                                "score": round(r.get("score", 0), 2),
                                "method": r.get("retrieval_method", "vector"),
                            }
                            for r in kb_results
                        ],
                    })
    except Exception as e:
        # 知识库检索失败不影响主流程
        import logging
        logging.getLogger(__name__).debug(f"知识库检索跳过: {e}")

    async for chunk in agent.call_llm_with_agent_loop(messages, user=user):
        # chunk 已经是 SSE 格式字符串
        yield chunk


# ============ 向后兼容 ============
# 保留旧的函数签名，内部调用新的 AgentService

SYSTEM_PROMPT = """你是一个专业的测试管理系统AI助手。你可以帮助用户查询、操作和分析系统中的所有对象。

系统包含以下模块和对象：

1. **产品管理(PMS)**：产品(product)、模块(module)、版本(version)、需求(requirement)
2. **测试管理(TMS)**：测试用例(testcase)、测试计划(testplan)、测试设计(testdesign)、测试报告(testreport)、缺陷(bug)、执行任务(job)
3. **运维管理(OMS)**：环境(env)、主机(host)、节点(node)

你可以通过工具来：
- 查询对象列表（支持过滤和搜索）
- 获取对象详情
- 创建新对象
- 更新对象
- 删除对象（请谨慎，需确认）
- 统计分析数据（按字段分组统计）
- 统计对象数量

注意事项：
- 创建/更新/删除操作前请先确认用户意图
- 删除操作不可逆，务必提醒用户
- 查询结果可能较多，默认限制50条
- 回答时请使用中文
"""


async def call_openai_stream(messages, config, user=None):
    """
    调用 OpenAI Chat Completions API（流式）
    向后兼容，内部使用 AgentService
    """
    # 向后兼容：使用 chat 智能体的默认 agent_id
    from .models import AiAgentConfig
    _chat_agent = await sync_to_async(AiAgentConfig.objects.filter(is_builtin=True).afirst)()
    _cid = str(_chat_agent.agent_id) if _chat_agent else "chat"
    async for chunk in call_agent_stream(_cid, messages, config, user):
        yield chunk
