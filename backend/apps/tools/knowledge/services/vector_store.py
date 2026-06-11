# -*- coding: utf-8 -*-
"""
向量存储
使用 LanceDB 作为默认向量数据库（参照 AnythingLLM）
支持按知识库 ID 分表实现命名空间隔离
"""

import json
import logging
import os
import uuid
from abc import ABC, abstractmethod
from typing import List, Optional

from django.conf import settings

logger = logging.getLogger(__name__)


class BaseVectorStore(ABC):
    """向量存储抽象基类"""

    @abstractmethod
    async def add_vectors(self, namespace: str, vectors: List[dict]) -> bool:
        """
        添加向量
        vectors: [{"id": str, "vector": List[float], "metadata": dict, "content": str}, ...]
        """
        pass

    @abstractmethod
    async def search(self, namespace: str, query_vector: List[float],
                     top_k: int = 4, similarity_threshold: float = 0.25) -> List[dict]:
        """
        相似性搜索
        返回: [{"id": str, "content": str, "score": float, "metadata": dict}, ...]
        """
        pass

    @abstractmethod
    async def delete_vectors(self, namespace: str, vector_ids: List[str]) -> bool:
        """删除向量"""
        pass

    @abstractmethod
    async def delete_namespace(self, namespace: str) -> bool:
        """删除整个命名空间"""
        pass


class LanceDBVectorStore(BaseVectorStore):
    """LanceDB 向量存储实现"""

    def __init__(self):
        self._db = None
        self._storage_dir = os.path.join(settings.MEDIA_ROOT, "lancedb")
        os.makedirs(self._storage_dir, exist_ok=True)

    def _get_db(self):
        """获取 LanceDB 连接"""
        if self._db is None:
            try:
                import lancedb
                self._db = lancedb.connect(self._storage_dir)
            except ImportError:
                raise ImportError("lancedb 未安装，请运行: pip install lancedb")
        return self._db

    def _table_name(self, namespace: str) -> str:
        """命名空间转表名"""
        return f"kb_{namespace.replace('-', '_')}"

    async def add_vectors(self, namespace: str, vectors: List[dict]) -> bool:
        """添加向量到 LanceDB"""
        try:
            import pyarrow as pa

            db = self._get_db()
            table_name = self._table_name(namespace)

            # 准备数据
            data = {
                "id": [v["id"] for v in vectors],
                "vector": [v["vector"] for v in vectors],
                "content": [v.get("content", "") for v in vectors],
                "metadata": [json.dumps(v.get("metadata", {}), ensure_ascii=False) for v in vectors],
            }
            table = pa.table(data)

            try:
                # 尝试打开已有表并追加
                existing_table = db.open_table(table_name)
                existing_table.add(table)
                logger.info(f"向量表 {table_name} 追加 {len(vectors)} 条记录")
            except Exception:
                # 表不存在，创建新表
                db.create_table(table_name, table)
                logger.info(f"创建向量表 {table_name}，写入 {len(vectors)} 条记录")

            return True
        except Exception as e:
            logger.error(f"添加向量失败: {e}")
            return False

    async def search(self, namespace: str, query_vector: List[float],
                     top_k: int = 4, similarity_threshold: float = 0.25) -> List[dict]:
        """在 LanceDB 中执行相似性搜索"""
        try:
            db = self._get_db()
            table_name = self._table_name(namespace)

            try:
                table = db.open_table(table_name)
            except Exception:
                logger.warning(f"向量表 {table_name} 不存在")
                return []

            # LanceDB 搜索
            results = table.search(query_vector).limit(top_k).to_pandas()

            search_results = []
            for _, row in results.iterrows():
                score = float(row.get("_distance", 1.0))
                # LanceDB 返回的是距离，需要转换为相似度
                similarity = 1.0 - score
                if similarity >= similarity_threshold:
                    metadata = {}
                    try:
                        metadata = json.loads(row.get("metadata", "{}"))
                    except (json.JSONDecodeError, TypeError):
                        pass
                    search_results.append({
                        "id": str(row.get("id", "")),
                        "content": str(row.get("content", "")),
                        "score": similarity,
                        "metadata": metadata,
                    })

            return search_results
        except Exception as e:
            logger.error(f"向量搜索失败: {e}")
            return []

    async def delete_vectors(self, namespace: str, vector_ids: List[str]) -> bool:
        """删除指定向量"""
        try:
            db = self._get_db()
            table_name = self._table_name(namespace)
            table = db.open_table(table_name)
            table.delete(f"id IN {tuple(vector_ids)}" if len(vector_ids) > 1 else f"id = '{vector_ids[0]}'")
            return True
        except Exception as e:
            logger.error(f"删除向量失败: {e}")
            return False

    async def delete_namespace(self, namespace: str) -> bool:
        """删除整个命名空间（表）"""
        try:
            db = self._get_db()
            table_name = self._table_name(namespace)
            db.drop_table(table_name)
            return True
        except Exception as e:
            logger.error(f"删除命名空间失败: {e}")
            return False


def get_vector_store() -> BaseVectorStore:
    """获取向量存储实例"""
    return LanceDBVectorStore()
