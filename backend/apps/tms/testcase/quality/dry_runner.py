# -*- coding: utf-8 -*-
"""
L4 试运行检查器
pytest --collect-only / playwright test --list
可选，按需触发
"""

import subprocess
import os
import tempfile


class DryRunner:
    """L4 试运行 — 可选，验证脚本可被框架收集"""

    def __init__(self, framework_type="pytest"):
        self.framework_type = framework_type

    def check(self, script_content, testcase_data=None):
        """执行试运行检查

        Returns:
            dict: {
                "layer": "L4",
                "name": "试运行",
                "passed": bool,
                "blocking": False,
                "score": int,
                "collected": int or None,
                "error": str or None,
            }
        """
        # 创建临时目录和文件
        try:
            with tempfile.TemporaryDirectory() as tmpdir:
                if self.framework_type == "playwright":
                    return self._dry_run_playwright(script_content, tmpdir)
                else:
                    return self._dry_run_pytest(script_content, tmpdir)
        except Exception as e:
            return {
                "layer": "L4",
                "name": "试运行",
                "passed": False,
                "blocking": False,
                "score": 0,
                "collected": None,
                "error": str(e),
            }

    def _dry_run_pytest(self, script_content, tmpdir):
        """Pytest 试运行：pytest --collect-only"""
        script_path = os.path.join(tmpdir, "test_script.py")
        with open(script_path, "w", encoding="utf-8") as f:
            f.write(script_content)

        try:
            result = subprocess.run(
                ["python", "-m", "pytest", "--collect-only", "-q", script_path],
                capture_output=True, text=True, timeout=30,
                cwd=tmpdir,
            )
            # 解析收集到的用例数
            output = result.stdout + result.stderr
            collected = None
            if "collected" in output:
                match = __import__("re").search(r"(\d+)\s+collected", output)
                if match:
                    collected = int(match.group(1))

            passed = result.returncode == 0 or collected is not None and collected > 0
            return {
                "layer": "L4",
                "name": "试运行",
                "passed": passed,
                "blocking": False,
                "score": 100 if passed else 0,
                "collected": collected,
                "error": result.stderr[:200] if result.returncode != 0 else None,
            }
        except (subprocess.TimeoutExpired, FileNotFoundError):
            return {
                "layer": "L4",
                "name": "试运行",
                "passed": False,
                "blocking": False,
                "score": 0,
                "collected": None,
                "error": "试运行超时或 pytest 未安装",
            }

    def _dry_run_playwright(self, script_content, tmpdir):
        """Playwright 试运行：playwright test --list"""
        script_path = os.path.join(tmpdir, "test_script.spec.ts")
        with open(script_path, "w", encoding="utf-8") as f:
            f.write(script_content)

        try:
            result = subprocess.run(
                ["npx", "playwright", "test", "--list", script_path],
                capture_output=True, text=True, timeout=30,
                cwd=tmpdir,
            )
            passed = result.returncode == 0
            return {
                "layer": "L4",
                "name": "试运行",
                "passed": passed,
                "blocking": False,
                "score": 100 if passed else 0,
                "collected": None,
                "error": result.stderr[:200] if result.returncode != 0 else None,
            }
        except (subprocess.TimeoutExpired, FileNotFoundError):
            return {
                "layer": "L4",
                "name": "试运行",
                "passed": False,
                "blocking": False,
                "score": 0,
                "collected": None,
                "error": "试运行超时或 Playwright 未安装",
            }
