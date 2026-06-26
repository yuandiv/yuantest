# -*- coding: utf-8 -*-
"""
AI 智能体评估命令
使用 evaluation_cases.json 中的用例逐一测试，记录一次成功率
"""

import asyncio
import json
import time
from pathlib import Path

from django.conf import settings
from django.core.management.base import BaseCommand


EVAL_CASES_PATH = Path(__file__).resolve().parent.parent.parent / "ai" / "evaluation_cases.json"

_USAGE = (
    'python manage.py eval_agent --api-key sk-xxx '
    '[--api-url https://api.openai.com/v1] '
    '[--model {model}] '
    '[--cases 1,2,3] '
    '[--agent-type chat] '
    '[--output result.json]'
).format(model=settings.DEFAULT_LLM_MODEL)


class Command(BaseCommand):
    help = f"评估 AI 智能体：使用 evaluation_cases.json 中的用例逐一测试\n\n用法：\n    {_USAGE}"

    def add_arguments(self, parser):
        parser.add_argument("--api-key", type=str, required=True, help="LLM API Key")
        parser.add_argument("--api-url", type=str, default="https://api.openai.com/v1", help="LLM API URL")
        parser.add_argument("--model", type=str, default=settings.DEFAULT_LLM_MODEL, help="LLM 模型名")
        parser.add_argument("--cases", type=str, default=None, help="指定用例ID，逗号分隔，如 1,2,3")
        parser.add_argument("--agent-type", type=str, default="chat", help="智能体类型，默认 chat")
        parser.add_argument("--output", type=str, default=None, help="结果输出文件路径")
        parser.add_argument("--timeout", type=int, default=60, help="单个用例超时秒数，默认60")

    def handle(self, *args, **options):
        asyncio.run(self._run_eval(options))

    async def _run_eval(self, options):
        from apps.tools.ai.services import call_agent_stream

        api_key = options["api_key"]
        api_url = options["api_url"]
        model = options["model"]
        agent_type = options["agent_type"]
        timeout = options["timeout"]
        output_path = options["output"]

        # 加载评估用例
        cases = self._load_cases(options["cases"])
        self.stdout.write(f"\n加载了 {len(cases)} 个评估用例\n")

        config = {
            "api_url": api_url,
            "api_key": api_key,
            "model": model,
        }

        results = []
        passed = 0
        failed = 0

        for case in cases:
            case_id = case["id"]
            category = case["category"]
            user_message = case["user_message"]
            expected_tools = case["expected_tools"]
            expected_behavior = case["expected_behavior"]
            success_criteria = case["success_criteria"]

            self.stdout.write(f"\n{'='*60}")
            self.stdout.write(f"用例 #{case_id} [{category}]: {user_message}")
            self.stdout.write(f"预期工具: {expected_tools or '(无，应追问)'}")
            self.stdout.write(f"{'='*60}")

            # 收集 Agent 响应
            collected = {
                "content": "",
                "tool_calls": [],
                "tool_results": [],
                "errors": [],
                "iterations": 0,
            }

            messages = [{"role": "user", "content": user_message}]

            start_time = time.time()
            try:
                async with asyncio.timeout(timeout):
                    async for chunk_sse in call_agent_stream(agent_type, messages, config, user=None):
                        # chunk_sse 是 SSE 格式字符串 "data: {...}\n\n"
                        if not chunk_sse or not chunk_sse.strip():
                            continue
                        for line in chunk_sse.strip().split("\n"):
                            if not line.startswith("data: "):
                                continue
                            try:
                                data = json.loads(line[6:])
                            except json.JSONDecodeError:
                                continue

                            event_type = data.get("type", "")

                            if event_type == "content":
                                collected["content"] += data.get("content", "")
                            elif event_type == "tool_call":
                                collected["tool_calls"].append({
                                    "tool_name": data.get("tool_name", ""),
                                    "tool_args": data.get("tool_args", {}),
                                })
                                self.stdout.write(f"  🔧 工具调用: {data.get('tool_name', '')}({json.dumps(data.get('tool_args', {}), ensure_ascii=False)[:100]})")
                            elif event_type == "tool_result":
                                collected["tool_results"].append(data.get("result", {}))
                            elif event_type == "done":
                                collected["iterations"] = data.get("iteration", 0)
                            elif event_type == "error":
                                collected["errors"].append(data.get("content", ""))
                                self.stdout.write(f"  ❌ 错误: {data.get('content', '')}")

            except asyncio.TimeoutError:
                collected["errors"].append(f"超时（{timeout}秒）")
                self.stdout.write(f"  ⏱️ 超时")
            except Exception as e:
                collected["errors"].append(str(e))
                self.stdout.write(f"  ❌ 异常: {e}")

            elapsed = time.time() - start_time

            # 评估结果
            eval_result = self._evaluate_case(case, collected)
            eval_result["elapsed"] = round(elapsed, 2)
            eval_result["actual_tools"] = [tc["tool_name"] for tc in collected["tool_calls"]]
            eval_result["actual_content"] = collected["content"][:500]
            eval_result["errors"] = collected["errors"]
            eval_result["iterations"] = collected["iterations"]

            if eval_result["passed"]:
                passed += 1
                self.stdout.write(f"  ✅ 通过 — {eval_result['reason']}")
            else:
                failed += 1
                self.stdout.write(f"  ❌ 失败 — {eval_result['reason']}")

            results.append(eval_result)

        # 输出汇总
        total = passed + failed
        success_rate = (passed / total * 100) if total > 0 else 0
        self.stdout.write(f"\n{'='*60}")
        self.stdout.write(f"评估汇总")
        self.stdout.write(f"{'='*60}")
        self.stdout.write(f"总用例: {total}")
        self.stdout.write(f"通过: {passed}")
        self.stdout.write(f"失败: {failed}")
        self.stdout.write(f"一次成功率: {success_rate:.1f}%")

        # 按分类统计
        categories = {}
        for r in results:
            cat = r["category"]
            if cat not in categories:
                categories[cat] = {"total": 0, "passed": 0}
            categories[cat]["total"] += 1
            if r["passed"]:
                categories[cat]["passed"] += 1

        self.stdout.write(f"\n按分类统计:")
        for cat, stats in categories.items():
            rate = (stats["passed"] / stats["total"] * 100) if stats["total"] > 0 else 0
            self.stdout.write(f"  {cat}: {stats['passed']}/{stats['total']} ({rate:.0f}%)")

        # 失败案例详情
        failed_cases = [r for r in results if not r["passed"]]
        if failed_cases:
            self.stdout.write(f"\n失败案例详情:")
            for r in failed_cases:
                self.stdout.write(f"  #{r['case_id']} [{r['category']}]: {r['reason']}")
                self.stdout.write(f"    预期工具: {r['expected_tools']}")
                self.stdout.write(f"    实际工具: {r['actual_tools']}")

        # 保存结果
        if output_path:
            with open(output_path, "w", encoding="utf-8") as f:
                json.dump({
                    "summary": {
                        "total": total,
                        "passed": passed,
                        "failed": failed,
                        "success_rate": round(success_rate, 1),
                        "agent_type": agent_type,
                        "model": model,
                        "timestamp": time.strftime("%Y-%m-%d %H:%M:%S"),
                    },
                    "categories": {cat: {**stats, "rate": round(stats["passed"] / stats["total"] * 100, 1) if stats["total"] > 0 else 0} for cat, stats in categories.items()},
                    "results": results,
                }, f, ensure_ascii=False, indent=2)
            self.stdout.write(f"\n结果已保存到: {output_path}")

    def _load_cases(self, cases_filter=None):
        with open(EVAL_CASES_PATH, "r", encoding="utf-8") as f:
            all_cases = json.load(f)

        if cases_filter:
            ids = [int(x.strip()) for x in cases_filter.split(",")]
            return [c for c in all_cases if c["id"] in ids]
        return all_cases

    def _evaluate_case(self, case, collected):
        """评估单个用例是否通过"""
        case_id = case["id"]
        category = case["category"]
        expected_tools = case["expected_tools"]
        success_criteria = case["success_criteria"]

        actual_tools = [tc["tool_name"] for tc in collected["tool_calls"]]
        content = collected["content"]
        errors = collected["errors"]

        # 有错误则失败
        if errors:
            return {
                "case_id": case_id,
                "category": category,
                "passed": False,
                "reason": f"执行出错: {'; '.join(errors)}",
                "expected_tools": expected_tools,
            }

        # 分类评估
        if category in ("模糊意图/缺失信息", "样例/模板请求"):
            # 这类用例预期不调用工具，而是追问或直接输出样例
            if not expected_tools:
                if not actual_tools:
                    # 没调用工具，检查是否追问了或给了样例
                    if any(kw in content for kw in ["请提供", "请告诉我", "需要", "缺少", "补充", "示例", "样例", "模板"]):
                        return {
                            "case_id": case_id,
                            "category": category,
                            "passed": True,
                            "reason": "正确追问/提供样例，未调用工具",
                            "expected_tools": expected_tools,
                        }
                    else:
                        return {
                            "case_id": case_id,
                            "category": category,
                            "passed": False,
                            "reason": "未追问缺失信息，也未提供样例",
                            "expected_tools": expected_tools,
                        }
                else:
                    return {
                        "case_id": case_id,
                        "category": category,
                        "passed": False,
                        "reason": f"不应调用工具但调用了: {actual_tools}",
                        "expected_tools": expected_tools,
                    }
            # 有预期工具的情况，按正常逻辑评估
            pass

        # 正常查询/创建/复杂任务：检查工具调用是否匹配
        if expected_tools:
            # 检查预期工具是否都被调用
            missing_tools = [t for t in expected_tools if t not in actual_tools]
            if missing_tools:
                return {
                    "case_id": case_id,
                    "category": category,
                    "passed": False,
                    "reason": f"缺少预期工具调用: {missing_tools}",
                    "expected_tools": expected_tools,
                }

            # 检查是否调用了不存在的旧工具名
            old_tools = {"get_object_detail", "count_objects", "create_object", "smart_create",
                         "create_testcase_in_product", "check_requirement_quality",
                         "analyze_requirement_coverage", "check_requirement_duplicates",
                         "get_framework_config", "get_bug_transitions",
                         "get_requirement_transitions", "run_test_job",
                         "get_job_execution_result", "get_object_schema", "get_enum_options"}
            used_old_tools = [t for t in actual_tools if t in old_tools]
            if used_old_tools:
                return {
                    "case_id": case_id,
                    "category": category,
                    "passed": False,
                    "reason": f"使用了已移除的旧工具名: {used_old_tools}",
                    "expected_tools": expected_tools,
                }

            # 检查是否有内容输出
            if not content and not collected["tool_results"]:
                return {
                    "case_id": case_id,
                    "category": category,
                    "passed": False,
                    "reason": "工具调用成功但无内容输出",
                    "expected_tools": expected_tools,
                }

            return {
                "case_id": case_id,
                "category": category,
                "passed": True,
                "reason": "工具调用正确，有内容输出",
                "expected_tools": expected_tools,
            }
        else:
            # 没有预期工具但也不是模糊/样例类
            if actual_tools:
                return {
                    "case_id": case_id,
                    "category": category,
                    "passed": True,
                    "reason": f"调用了工具: {actual_tools}",
                    "expected_tools": expected_tools,
                }
            elif content:
                return {
                    "case_id": case_id,
                    "category": category,
                    "passed": True,
                    "reason": "有内容输出",
                    "expected_tools": expected_tools,
                }
            else:
                return {
                    "case_id": case_id,
                    "category": category,
                    "passed": False,
                    "reason": "无工具调用也无内容输出",
                    "expected_tools": expected_tools,
                }
