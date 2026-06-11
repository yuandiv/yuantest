# -*- coding: utf-8 -*-
"""
脚本双向同步服务
数据库 ↔ Git 仓库
"""

from django.utils import timezone
from utils.gitlib import GitRepository
from apps.tms.testcase.adapters.registry import get_adapter
from apps.tms.testcase.models import ScriptRepository
from apps.tms.testcase.project import build_project


class SyncService:
    """脚本双向同步服务"""

    def sync_to_git(self, product, testcases=None):
        """数据库 → Git：用适配器生成项目 → commit + push

        Args:
            product: 产品对象
            testcases: 用例列表（可选，默认查询该产品所有用例）

        Returns:
            dict: {"status": "success", "commit": str}
        """
        repo_config = ScriptRepository.objects.get(product=product)
        repo = GitRepository(repo_config.local_path, repo_config.repo_url, repo_config.branch)

        # 拉取最新
        repo.pull()

        # 用适配器生成项目文件
        if testcases is None:
            from apps.tms.testcase.models import TestCase
            testcases = TestCase.objects.filter(product=product)
        build_project(repo_config.local_path, product, None, testcases)

        # 提交推送
        timestamp = timezone.now().strftime('%Y-%m-%d %H:%M')
        repo.commit_and_push(f"同步脚本 - {product.name} - {timestamp}", repo_config.branch)

        # 更新同步记录
        repo_config.last_sync = timezone.now()
        repo_config.last_commit = repo.get_current_commit()
        repo_config.save()

        return {"status": "success", "commit": repo_config.last_commit}

    def sync_from_git(self, product):
        """Git → 数据库：pull → 用适配器解析文件 → 更新数据库

        Args:
            product: 产品对象

        Returns:
            dict: {"status": "success", "commit": str}
        """
        repo_config = ScriptRepository.objects.get(product=product)
        repo = GitRepository(repo_config.local_path, repo_config.repo_url, repo_config.branch)

        # 拉取最新
        repo.pull()

        # 用适配器解析文件并更新数据库
        adapter = get_adapter(product.framework_type)
        from apps.pms.product.models import Product as ProductModel
        from apps.pms.module.models import Module
        adapter.load_project(repo_config.local_path, ProductModel, Module, None)

        # 更新同步记录
        repo_config.last_sync = timezone.now()
        repo_config.last_commit = repo.get_current_commit()
        repo_config.save()

        return {"status": "success", "commit": repo_config.last_commit}

    def get_history(self, product, max_count=20):
        """获取脚本版本历史

        Args:
            product: 产品对象
            max_count: 最大返回条数

        Returns:
            list: 提交记录列表
        """
        repo_config = ScriptRepository.objects.get(product=product)
        repo = GitRepository(repo_config.local_path, repo_config.repo_url, repo_config.branch)
        return repo.log(max_count)

    def revert_to(self, product, commit_hash):
        """回滚到指定版本

        Args:
            product: 产品对象
            commit_hash: 目标 commit hash

        Returns:
            dict: {"status": "success", "commit": str}
        """
        repo_config = ScriptRepository.objects.get(product=product)
        repo = GitRepository(repo_config.local_path, repo_config.repo_url, repo_config.branch)
        repo.revert(commit_hash)
        # 回滚后同步到数据库
        return self.sync_from_git(product)

    def get_diff(self, product, commit1, commit2=None):
        """获取版本差异

        Args:
            product: 产品对象
            commit1: 起始 commit
            commit2: 结束 commit（可选，默认与当前比较）

        Returns:
            str: diff 内容
        """
        repo_config = ScriptRepository.objects.get(product=product)
        repo = GitRepository(repo_config.local_path, repo_config.repo_url, repo_config.branch)
        return repo.diff(commit1, commit2)
