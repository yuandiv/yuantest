# -*- coding: utf-8 -*-
"""
嵌入服务
调用远程 OpenAI 兼容 API 进行文本嵌入
"""

import hashlib
import logging
from typing import List

import httpx

logger = logging.getLogger(__name__)

DEFAULT_BATCH_SIZE = 25


class EmbeddingService:
    """嵌入服务"""

    def __init__(self, config: dict = None):
        self.config = config or {}

    def _get_api_url(self) -> str:
        url = (self.config.get("api_url") or "https://api.openai.com/v1").rstrip("/")
        # 0.0.0.0 是监听地址，不可用于连接，自动替换为 127.0.0.1
        url = url.replace("://0.0.0.0:", "://127.0.0.1:")
        if not url.endswith("/v1") and not url.endswith("/v1/"):
            url = url + "/v1"
        return url

    def _get_api_key(self) -> str:
        return self.config.get("api_key", "")

    def _get_model(self) -> str:
        return self.config.get("embedding_model", "BAAI/bge-small-zh-v1.5")

    def _build_headers(self) -> dict:
        headers = {"Content-Type": "application/json"}
        api_key = self._get_api_key()
        if api_key:
            headers["Authorization"] = f"Bearer {api_key}"
        return headers

    def embed_query(self, text: str) -> List[float]:
        results = self.embed_texts([text])
        return results[0] if results else []

    def embed_texts(self, texts: List[str]) -> List[List[float]]:
        if not texts:
            return []

        url = f"{self._get_api_url()}/embeddings"
        headers = self._build_headers()
        model_name = self._get_model()

        all_embeddings = []
        for i in range(0, len(texts), DEFAULT_BATCH_SIZE):
            batch = texts[i:i + DEFAULT_BATCH_SIZE]
            payload = {"model": model_name, "input": batch}
            try:
                with httpx.Client(timeout=httpx.Timeout(60.0)) as client:
                    response = client.post(url, json=payload, headers=headers)
                    response.raise_for_status()
                    data = response.json()
                sorted_data = sorted(data.get("data", []), key=lambda x: x.get("index", 0))
                all_embeddings.extend([item["embedding"] for item in sorted_data])
            except Exception as e:
                logger.error(f"嵌入 API 请求失败: {e}")
                raise
        return all_embeddings

    @staticmethod
    def compute_hash(text: str) -> str:
        return hashlib.sha256(text.encode("utf-8")).hexdigest()
