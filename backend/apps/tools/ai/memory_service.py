# -*- coding: utf-8 -*-
"""
P3 长期记忆服务

功能：
1. 对话结束时自动提取记忆（调 LLM 生成结构化摘要 + 重要性评估）
2. 记忆向量化存储（复用 EmbeddingService）
3. 对话开始时检索相关记忆（向量相似度 + 重要性加权排序）
4. 记忆衰减管理（低重要性 + 低访问次数的记忆标记为不活跃）

记忆注入流程：
    用户提问 → MemoryService.search_relevant() → 检索 top_k 相关记忆
    → 格式化为上下文 → 注入 system prompt 的"## 用户历史记忆"节

记忆提取流程：
    对话结束 → MemoryService.extract_from_conversation() → LLM 分析对话
    → 生成记忆条目 → 向量化 → 存储到 AiMemory 表
"""

import logging
import json
from typing import Dict, List, Optional

from asgiref.sync import sync_to_async
from django.db.models import F

logger = logging.getLogger(__name__)

# 记忆检索默认参数
DEFAULT_MEMORY_TOP_K = 5
DEFAULT_MEMORY_SIMILARITY_THRESHOLD = 0.3
# 记忆提取的对话最小消息数（太短的对话不提取记忆）
MIN_MESSAGES_FOR_EXTRACTION = 4


class MemoryService:
    """长期记忆服务"""

    async def search_relevant(
        self,
        query: str,
        user,
        agent_config=None,
        top_k: int = DEFAULT_MEMORY_TOP_K,
    ) -> List[Dict]:
        """
        检索与当前查询相关的用户记忆

        流程：
        1. 将 query 嵌入为向量
        2. 在该用户的活跃记忆中执行相似度搜索
        3. 按相似度 × 重要性加权排序
        4. 返回 top_k 条记忆
        5. 异步递增访问次数

        Args:
            query: 当前用户查询
            user: 当前用户
            agent_config: 智能体配置（可选，限定记忆范围）
            top_k: 返回的记忆条数

        Returns:
            [{"content": str, "memory_type": str, "importance": float, "score": float}, ...]
        """
        if not query or not user:
            return []

        from .models import AiMemory

        # 获取用户活跃记忆
        qs = AiMemory.objects.filter(user=user, is_active=True)
        if agent_config:
            qs = qs.filter(agent_config=agent_config)

        memories = await sync_to_async(list)(
            qs.values("id", "content", "memory_type", "importance", "embedding")
        )

        if not memories:
            return []

        # 过滤出有 embedding 的记忆
        memories_with_emb = [m for m in memories if m.get("embedding")]
        if not memories_with_emb:
            return []

        # 获取嵌入配置（从智能体关联的知识库，或默认配置）
        embedding_config = await self._get_embedding_config(agent_config)
        if not embedding_config:
            logger.warning("无法获取嵌入配置，跳过记忆检索")
            return []

        # 嵌入当前查询
        from apps.tools.knowledge.services.embedding_service import EmbeddingService
        embedding_service = EmbeddingService(embedding_config)
        try:
            query_vector = await sync_to_async(embedding_service.embed_query)(query)
        except Exception as e:
            logger.error(f"记忆检索查询嵌入失败: {e}")
            return []

        if not query_vector:
            return []

        # 计算相似度（余弦相似度）
        scored_memories = []
        for mem in memories_with_emb:
            mem_vector = mem.get("embedding", [])
            if not mem_vector or len(mem_vector) != len(query_vector):
                continue
            similarity = _cosine_similarity(query_vector, mem_vector)
            # 加权分数 = 相似度 × 0.7 + 重要性 × 0.3
            weighted_score = similarity * 0.7 + mem.get("importance", 0.5) * 0.3
            if weighted_score >= DEFAULT_MEMORY_SIMILARITY_THRESHOLD:
                scored_memories.append({
                    "id": str(mem["id"]),
                    "content": mem["content"],
                    "memory_type": mem["memory_type"],
                    "importance": mem["importance"],
                    "score": round(weighted_score, 4),
                    "similarity": round(similarity, 4),
                })

        # 按加权分数排序
        scored_memories.sort(key=lambda x: x["score"], reverse=True)
        top_memories = scored_memories[:top_k]

        # 异步递增访问次数
        if top_memories:
            memory_ids = [m["id"] for m in top_memories]
            await sync_to_async(
                lambda: AiMemory.objects.filter(id__in=memory_ids).update(
                    access_count=F("access_count") + 1
                )
            )()

        return top_memories

    async def extract_from_conversation(
        self,
        conversation_id: str,
        user,
        agent_config=None,
    ) -> List[Dict]:
        """
        从已完成的对话中提取长期记忆

        流程：
        1. 读取对话的所有消息
        2. 调用 LLM 分析对话，提取结构化记忆条目
        3. 向量化每条记忆
        4. 存储到 AiMemory 表

        只在对话有足够消息时触发（>= MIN_MESSAGES_FOR_EXTRACTION）

        Args:
            conversation_id: 对话ID
            user: 当前用户
            agent_config: 智能体配置

        Returns:
            提取的记忆条目列表
        """
        from .models import AiConversation, AiMessage, AiMemory

        try:
            conversation = await AiConversation.objects.aget(id=conversation_id)
        except AiConversation.DoesNotExist:
            return []

        # 读取对话消息
        messages = await sync_to_async(list)(
            AiMessage.objects.filter(conversation=conversation)
            .exclude(role__in=["thinking", "plan", "tool"])
            .order_by("create_time")
            .values("role", "content")
        )

        if len(messages) < MIN_MESSAGES_FOR_EXTRACTION:
            logger.info(f"对话消息数 {len(messages)} 不足 {MIN_MESSAGES_FOR_EXTRACTION}，跳过记忆提取")
            return []

        # 构建 LLM 分析的输入
        conversation_text = self._format_conversation_for_extraction(messages)

        # 获取 LLM 配置
        llm_config = await self._get_llm_config(agent_config)
        if not llm_config or not llm_config.get("api_key"):
            logger.warning("无法获取 LLM 配置，跳过记忆提取")
            return []

        # 调用 LLM 提取记忆
        memory_entries = await self._llm_extract_memories(
            conversation_text, llm_config
        )

        if not memory_entries:
            return []

        # 向量化并存储
        embedding_config = await self._get_embedding_config(agent_config)
        saved_memories = []

        for entry in memory_entries:
            # 向量化记忆内容
            embedding = None
            if embedding_config:
                try:
                    from apps.tools.knowledge.services.embedding_service import EmbeddingService
                    emb_service = EmbeddingService(embedding_config)
                    embedding = await sync_to_async(emb_service.embed_query)(entry["content"])
                except Exception as e:
                    logger.warning(f"记忆向量化失败: {e}")

            memory = await AiMemory.objects.acreate(
                user=user,
                agent_config=agent_config,
                memory_type=entry.get("memory_type", "context"),
                content=entry["content"],
                embedding=embedding,
                source_conversation=conversation,
                importance=entry.get("importance", 0.5),
                is_active=True,
                creator=user,
            )
            saved_memories.append({
                "id": str(memory.id),
                "content": entry["content"],
                "memory_type": entry.get("memory_type", "context"),
                "importance": entry.get("importance", 0.5),
            })

        logger.info(f"从对话 {conversation_id} 提取了 {len(saved_memories)} 条记忆")
        return saved_memories

    async def decay_memories(self, user=None):
        """
        记忆衰减管理：将低重要性 + 低访问次数的记忆标记为不活跃

        策略：
        - importance < 0.3 且 access_count == 0 且创建超过 7 天 → 标记不活跃
        - 可定期由 Celery 定时任务调用

        Args:
            user: 限定用户（None 则对所有用户）
        """
        from .models import AiMemory
        from datetime import timedelta
        from django.utils import timezone

        threshold_date = timezone.now() - timedelta(days=7)
        qs = AiMemory.objects.filter(
            is_active=True,
            importance__lt=0.3,
            access_count=0,
            create_time__lt=threshold_date,
        )
        if user:
            qs = qs.filter(user=user)

        count = await sync_to_async(lambda: qs.update(is_active=False))()
        logger.info(f"记忆衰减：标记 {count} 条记忆为不活跃")
        return count

    def format_memory_context(self, memories: List[Dict]) -> str:
        """将记忆格式化为 system prompt 上下文"""
        if not memories:
            return ""

        parts = []
        for m in memories:
            type_label = {
                "preference": "偏好",
                "pattern": "习惯",
                "context": "背景",
                "fact": "事实",
            }.get(m.get("memory_type", "context"), "背景")
            parts.append(f"- [{type_label}] {m['content']}")

        return "以下是关于该用户的历史记忆，请在回复时参考：\n" + "\n".join(parts)

    def _format_conversation_for_extraction(self, messages: List[Dict]) -> str:
        """格式化对话消息用于 LLM 记忆提取"""
        lines = []
        for msg in messages:
            role = msg.get("role", "user")
            content = msg.get("content", "")[:500]  # 截断长消息
            role_label = {"user": "用户", "assistant": "AI"}.get(role, role)
            lines.append(f"{role_label}: {content}")
        return "\n".join(lines)

    async def _llm_extract_memories(
        self, conversation_text: str, llm_config: dict
    ) -> List[Dict]:
        """调用 LLM 从对话中提取结构化记忆"""
        from .llm_service import LLMService

        extraction_prompt = """你是一个记忆提取专家。请分析以下对话，提取值得长期记忆的信息。

只提取具有长期价值的信息，忽略一次性的具体查询/操作（如"查询某个缺陷"不值得记忆，但"用户负责XX模块测试"值得记忆）。

输出格式（JSON数组，如果没有值得记忆的信息则返回空数组 []）：
```json
[
  {
    "memory_type": "preference|pattern|context|fact",
    "content": "简洁的记忆描述，一句话",
    "importance": 0.0-1.0
  }
]
```

记忆类型说明：
- preference: 用户偏好（如"喜欢简洁回复"、"偏好中文"）
- pattern: 操作模式（如"经常分析缺陷分布趋势"）
- context: 业务上下文（如"当前负责登录模块测试"）
- fact: 事实信息（如"用户是测试组长"）

重要性评分指南：
- 1.0: 非常重要（核心职责、强偏好）
- 0.7: 重要（常用模式、有价值的上下文）
- 0.4: 一般（偶发的偏好或上下文）
- 0.2: 较低（边缘信息）

规则：
1. 最多提取5条记忆
2. content 必须简洁，一句话描述
3. 不要提取具体的缺陷ID、用例ID等临时信息
4. 只输出JSON，不要其他文字"""

        messages = [
            {"role": "system", "content": extraction_prompt},
            {"role": "user", "content": f"请分析以下对话并提取记忆：\n\n{conversation_text}"},
        ]

        llm_service = LLMService(llm_config)
        try:
            result = await llm_service.chat(messages, temperature=0.3, max_tokens=1024)
            content = result.get("content", "")
            return self._parse_memory_json(content)
        except Exception as e:
            logger.error(f"LLM 记忆提取失败: {e}")
            return []

    def _parse_memory_json(self, content: str) -> List[Dict]:
        """解析 LLM 返回的记忆 JSON"""
        import re

        # 提取 JSON 数组
        json_match = re.search(r'```json\s*(.*?)\s*```', content, re.DOTALL)
        if json_match:
            content = json_match.group(1)
        else:
            json_match = re.search(r'\[.*\]', content, re.DOTALL)
            if json_match:
                content = json_match.group(0)

        try:
            entries = json.loads(content)
            if not isinstance(entries, list):
                return []
            # 验证每条记忆
            valid = []
            for e in entries[:5]:  # 最多5条
                if not isinstance(e, dict) or not e.get("content"):
                    continue
                valid.append({
                    "memory_type": e.get("memory_type", "context"),
                    "content": e["content"][:200],
                    "importance": max(0.0, min(1.0, float(e.get("importance", 0.5)))),
                })
            return valid
        except (json.JSONDecodeError, ValueError, TypeError) as e:
            logger.warning(f"记忆 JSON 解析失败: {e}, content={content[:200]}")
            return []

    async def _get_embedding_config(self, agent_config=None) -> Optional[dict]:
        """获取嵌入模型配置"""
        from apps.tools.knowledge.models import KnowledgeBaseAgent, KnowledgeBase

        # 优先从智能体关联的知识库获取
        if agent_config:
            bindings = await sync_to_async(list)(
                KnowledgeBaseAgent.objects.filter(
                    agent_config=agent_config
                ).select_related("knowledge_base", "knowledge_base__embedding_model_config")
            )
            for b in bindings:
                embed_cfg = b.knowledge_base.embedding_model_config
                if embed_cfg:
                    return {
                        "api_url": embed_cfg.api_url,
                        "api_key": embed_cfg.api_key,
                        "embedding_model": embed_cfg.model_name,
                    }

        # 回退：从任意知识库获取
        kb = await sync_to_async(
            lambda: KnowledgeBase.objects.filter(
                embedding_model_config__isnull=False
            ).select_related("embedding_model_config").first()
        )()
        if kb and kb.embedding_model_config:
            return {
                "api_url": kb.embedding_model_config.api_url,
                "api_key": kb.embedding_model_config.api_key,
                "embedding_model": kb.embedding_model_config.model_name,
            }
        return None

    async def _get_llm_config(self, agent_config=None) -> Optional[dict]:
        """获取 LLM 配置（用于记忆提取）"""
        from .models import AiModelConfig

        # 从工具类型模型配置获取
        model_cfg = await sync_to_async(
            lambda: AiModelConfig.objects.filter(
                is_active=True,
                model_type__contains="tool",
            ).first()
        )()
        if model_cfg:
            return {
                "api_url": model_cfg.api_url,
                "api_key": model_cfg.api_key,
                "model": model_cfg.model_name,
                "temperature": 0.3,
                "max_tokens": 1024,
            }
        return None


def _cosine_similarity(vec_a: List[float], vec_b: List[float]) -> float:
    """计算两个向量的余弦相似度"""
    if not vec_a or not vec_b or len(vec_a) != len(vec_b):
        return 0.0

    dot_product = sum(a * b for a, b in zip(vec_a, vec_b))
    norm_a = sum(a * a for a in vec_a) ** 0.5
    norm_b = sum(b * b for b in vec_b) ** 0.5

    if norm_a == 0 or norm_b == 0:
        return 0.0

    return dot_product / (norm_a * norm_b)


# 全局实例
memory_service = MemoryService()
