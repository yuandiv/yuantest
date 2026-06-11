# -*- coding: utf-8 -*-
"""
嵌入服务
复用 LLMService 的 OpenAI 兼容 API 模式调用 embedding 接口
参照 AnythingLLM 的嵌入引擎插件化设计
"""

import hashlib
import json
import logging
from typing import List, Optional

import httpx

logger = logging.getLogger(__name__)

# 默认嵌入参数
DEFAULT_BATCH_SIZE = 25


class EmbeddingService:
    """嵌入服务，支持 OpenAI 兼容 API"""

    def __init__(self, config: dict = None):
        self.config = config or {}

    def _get_api_url(self) -> str:
        url = self.config.get("embedding_api_url", "") or self.config.get("api_url", "https://api.openai.com/v1")
        url = url.rstrip("/")
        if not url.endswith("/v1") and not url.endswith("/v1/"):
            url = url + "/v1"
        return url

    def _get_api_key(self) -> str:
        return self.config.get("embedding_api_key", "") or self.config.get("api_key", "")

    def _get_model(self) -> str:
        return self.config.get("embedding_model", "text-embedding-3-small")

    def _get_dimensions(self) -> Optional[int]:
        return self.config.get("embedding_dimensions")

    def _build_headers(self) -> dict:
        headers = {"Content-Type": "application/json"}
        api_key = self._get_api_key()
        if api_key:
            headers["Authorization"] = f"Bearer {api_key}"
        return headers

    async def embed_query(self, text: str) -> List[float]:
        """嵌入单个查询文本"""
        results = await self.embed_texts([text])
        return results[0] if results else []

    async def embed_texts(self, texts: List[str]) -> List[List[float]]:
        """批量嵌入文本"""
        if not texts:
            return []

        url = f"{self._get_api_url()}/embeddings"
        headers = self._build_headers()
        model = self._get_model()

        all_embeddings = []
        batch_size = DEFAULT_BATCH_SIZE

        for i in range(0, len(texts), batch_size):
            batch = texts[i:i + batch_size]
            payload = {
                "model": model,
                "input": batch,
            }
            dimensions = self._get_dimensions()
            if dimensions:
                payload["dimensions"] = dimensions

            try:
                async with httpx.AsyncClient(timeout=httpx.Timeout(60.0)) as client:
                    response = await client.post(url, json=payload, headers=headers)
                    response.raise_for_status()
                    data = response.json()

                # 按 index 排序确保顺序正确
                embeddings_data = sorted(data.get("data", []), key=lambda x: x.get("index", 0))
                batch_embeddings = [item["embedding"] for item in embeddings_data]
                all_embeddings.extend(batch_embeddings)

            except httpx.HTTPStatusError as e:
                logger.error(f"嵌入 API 请求失败: {e.response.status_code} - {e.response.text}")
                raise
            except Exception as e:
                logger.error(f"嵌入计算异常: {e}")
                raise

        return all_embeddings

    @staticmethod
    def compute_hash(text: str) -> str:
        """计算文本的哈希值（用于嵌入缓存）"""
        return hashlib.sha256(text.encode('utf-8')).hexdigest()
