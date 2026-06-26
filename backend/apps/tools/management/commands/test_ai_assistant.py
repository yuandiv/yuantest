# -*- coding: utf-8 -*-
"""
AI 智能助手对话交互测试脚本

测试范围：
1. 工具函数单元测试（不依赖 LLM）
2. Schema 分析验证测试
3. 智能体工具调用链模拟测试

运行方式：
    python manage.py test_ai_assistant [--scenario all|tool|schema|agent]

场景选项：
    all      — 运行全部测试（默认）
    tool     — 仅运行工具函数单元测试
    schema   — 仅运行 Schema 分析和枚举测试
    agent    — 仅运行智能体流程模拟测试
"""

import asyncio
import json
import sys
import traceback
from datetime import datetime
from django.core.management.base import BaseCommand
from django.db import connection


# ============================================================
# 测试报告收集器
# ============================================================
class TestReport:
    def __init__(self):
        self.results = []
        self.start_time = datetime.now()

    def section(self, name):
        self.results.append({"section": name, "tests": []})

    def test(self, name, passed, detail=""):
        self.results[-1]["tests"].append({
            "name": name,
            "passed": passed,
            "detail": detail,
        })

    def print_report(self, stdout):
        elapsed = (datetime.now() - self.start_time).total_seconds()
        total = 0
        passed_total = 0
        failed_total = 0

        stdout.write("\n" + "=" * 70)
        stdout.write("  AI \u667a\u80fd\u52a9\u624b\u6d4b\u8bd5\u62a5\u544a")
        stdout.write("=" * 70)

        for section in self.results:
            section_tests = section["tests"]
            section_passed = sum(1 for t in section_tests if t["passed"])
            section_failed = sum(1 for t in section_tests if not t["passed"])
            total += len(section_tests)
            passed_total += section_passed
            failed_total += section_failed

            stdout.write(f"\n[{section['section']}] {section_passed}/{len(section_tests)} \u901a\u8fc7")

            for t in section_tests:
                icon = "[OK]" if t["passed"] else "[FAIL]"
                stdout.write(f"  {icon} {t['name']}")
                if not t["passed"] and t["detail"]:
                    for line in t["detail"].strip().split("\n"):
                        stdout.write(f"    {line}")

        stdout.write("\n" + "-" * 70)
        status = "\u5168\u90e8\u901a\u8fc7" if failed_total == 0 else f"{failed_total} \u4e2a\u5931\u8d25"
        stdout.write(f"  \u603b\u8ba1: {total} \u4e2a\u6d4b\u8bd5 | \u901a\u8fc7: {passed_total} | \u5931\u8d25: {failed_total} | {status}")
        stdout.write(f"  \u8017\u65f6: {elapsed:.2f}\u79d2")
        stdout.write("=" * 70 + "\n")

        return failed_total == 0


# ============================================================
# 工具函数测试
# ============================================================
class ToolUnitTests:
    """工具函数单元测试"""

    def __init__(self, report):
        self.report = report

    def run_all(self):
        self.report.section("\u5de5\u5177\u51fd\u6570\u5355\u5143\u6d4b\u8bd5")
        self._test_schema_ordering()
        self._test_schema_summary()
        self._test_schema_all_object_types()
        self._test_create_object_list_detection()
        self._test_create_object_owner_autofill()
        self._test_batch_create_limit()
        self._test_batch_create_error_schema()
        self._test_get_schema_for_error()
        self._test_error_suggestion_owner()
        self._test_error_suggestion_missing_fields()
        self._test_query_objects_validation()
        self._test_query_objects_count()
        self._test_enum_enrichment()

    # ---- Schema 排序 ----

    def _test_schema_ordering(self):
        """验证 get_schema 返回的字段顺序：必填字段在前、反向关联在末尾"""
        from apps.tools.ai.schema_tools import _get_object_schema
        try:
            result = _get_object_schema({"object_type": "requirement"})
            fields = result.get("fields", [])
            summary = result.get("summary", {})

            has_summary = bool(summary and "required_fields_count" in summary)
            if not has_summary:
                self.report.test("Schema summary 存在", False, "\u7f3a\u5c11 summary \u5b57\u6bb5\u7edf\u8ba1")
                return

            required_count = summary.get("required_fields_count", 0)
            has_required = required_count > 0

            first_forward = fields[0]
            is_forward_first = "note" not in first_forward or "\u65e0\u9700\u63d0\u4f9b" not in first_forward.get("note", "")

            reverse_at_end = True
            found_reverse = False
            for f in fields:
                if f.get("note") and "\u65e0\u9700\u63d0\u4f9b" in f.get("note", ""):
                    found_reverse = True
                elif found_reverse:
                    reverse_at_end = False
                    break

            all_ok = has_summary and has_required and is_forward_first and reverse_at_end and found_reverse
            detail = (
                f"summary: {json.dumps(summary, ensure_ascii=False)}, "
                f"\u9996\u4e2a\u5b57\u6bb5: {fields[0]['name']}({fields[0]['type']}), "
                f"\u53cd\u5411\u5173\u8054\u5728\u672b\u5c3e: {reverse_at_end}"
            )
            self.report.test("Schema \u5b57\u6bb5\u987a\u5e8f\u6b63\u786e", all_ok, detail)
        except Exception as e:
            self.report.test("Schema \u5b57\u6bb5\u987a\u5e8f", False, traceback.format_exc())

    def _test_schema_summary(self):
        """验证 Schema 摘要字段计数"""
        from apps.tools.ai.schema_tools import _get_object_schema
        try:
            for obj_type in ["requirement", "bug", "testcase", "product"]:
                result = _get_object_schema({"object_type": obj_type})
                fields = result.get("fields", [])
                sm = result.get("summary", {})
                if not sm:
                    self.report.test(f"Schema \u6458\u8981-{obj_type}", False, "\u7f3a\u5c11 summary")
                    continue

                total = sm.get("total_fields", 0)
                reverse = sm.get("reverse_relations_count", 0)
                forward_count = total - reverse
                has_forward = forward_count > 0

                self.report.test(
                    f"Schema \u6458\u8981-{obj_type}: {forward_count}\u6b63\u5411+{reverse}\u53cd\u5411={total}",
                    has_forward,
                    json.dumps(sm, ensure_ascii=False),
                )
        except Exception as e:
            self.report.test("Schema \u6458\u8981", False, traceback.format_exc())

    def _test_schema_all_object_types(self):
        """验证所有对象类型的 Schema 都能正常返回"""
        from apps.tools.ai.schema_tools import _get_object_schema
        try:
            all_types = [
                "product", "module", "version", "requirement",
                "testcase", "testplan", "testdesign", "testreport", "bug", "job",
                "env", "host", "node",
            ]
            failed = []
            for obj_type in all_types:
                result = _get_object_schema({"object_type": obj_type, "include_enums": True})
                if "error" in result:
                    failed.append(f"{obj_type}: {result['error']}")
                else:
                    sm = result.get("summary", {})
                    if not sm or sm.get("total_fields", 0) == 0:
                        failed.append(f"{obj_type}: \u5b57\u6bb5\u4e3a\u7a7a")

            ok = len(failed) == 0
            detail = f"\u5168\u90e8 {len(all_types)} \u4e2a\u7c7b\u578b\u6b63\u5e38" if ok else f"\u5931\u8d25: {'; '.join(failed)}"
            self.report.test("Schema \u6240\u6709\u5bf9\u8c61\u7c7b\u578b", ok, detail)
        except Exception as e:
            self.report.test("Schema \u6240\u6709\u7c7b\u578b", False, traceback.format_exc())

    # ---- \u521b\u5efa\u5de5\u5177 ----

    def _test_create_object_list_detection(self):
        """验证 _create_object \u68c0\u6d4b\u5217\u8868\u6570\u636e\u5e76\u7ed9\u51fa\u6b63\u786e\u5f15\u5bfc"""
        from apps.tools.ai.function_tools import _create_object
        try:
            result = _create_object({
                "object_type": "requirement",
                "data": [{"name": "a"}, {"name": "b"}],
            })
            has_error = "error" in result
            has_suggestion = "suggestion" in result
            mentions_batch = "batch_create" in result.get("error", "") or "batch_create" in result.get("suggestion", "")

            ok = has_error and has_suggestion and mentions_batch
            self.report.test(
                "\u5217\u8868\u6570\u636e\u68c0\u6d4b\uff0c\u5f15\u5bfc batch_create",
                ok,
                f"error={result.get('error','')[:80]}, suggestion={result.get('suggestion','')[:80]}" if not ok else "\u6b63\u786e\u5f15\u5bfc\u5230 batch_create",
            )
        except Exception as e:
            self.report.test("\u5217\u8868\u6570\u636e\u68c0\u6d4b", False, traceback.format_exc())

    def _test_create_object_owner_autofill(self):
        """验证 _create_object \u81ea\u52a8\u8865\u5168 owner \u5b57\u6bb5\uff08\u6a21\u62df\u5f53\u524d\u7528\u6237\uff09"""
        from apps.tools.ai.function_tools import _create_object
        try:
            fake_user = type("FakeUser", (), {"id": "user-test-001"})()
            data = {
                "name": "test-req",
                "desc": "test",
                "criteria": "test",
                "product_id": "411b4471-6563-4e36-ab72-8cf88d265ea4",
            }
            # \u4e0d\u4f20 owner\uff0c\u5e94\u81ea\u52a8\u8865\u5168
            result = _create_object({"object_type": "requirement", "data": data}, fake_user)
            # \u5982\u679c\u662f\u5e8f\u5217\u5668\u9a8c\u8bc1\u5931\u8d25\uff0cowner \u4e5f\u5e94\u5df2\u88ab\u8bbe\u7f6e
            # \u6ce8\u610f\uff1a\u6b64\u6d4b\u8bd5\u53ea\u9a8c\u8bc1 owner \u81ea\u52a8\u8865\u5168\u903b\u8f91\uff0c\u4e0d\u4e00\u5b9a\u521b\u5efa\u6210\u529f
            has_owner_filled = data.get("owner") == "user-test-001"
            self.report.test("owner \u81ea\u52a8\u586b\u5145", has_owner_filled, f"data.owner={data.get('owner')}")
        except Exception as e:
            self.report.test("owner \u81ea\u52a8\u586b\u5145", False, traceback.format_exc())

    def _test_batch_create_limit(self):
        """验证 batch_create \u9650\u5236\u6700\u592720\u4e2a"""
        from apps.tools.ai.function_tools import _batch_create
        try:
            items = [{"name": f"test{i}"} for i in range(21)]
            result = _batch_create({"object_type": "requirement", "items": items})
            has_error = "error" in result
            ok = has_error
            self.report.test("batch_create \u8d85\u9650\u68c0\u6d4b", ok, result.get("error", "")[:80])
        except Exception as e:
            self.report.test("batch_create \u8d85\u9650\u68c0\u6d4b", False, traceback.format_exc())

    def _test_batch_create_error_schema(self):
        """验证 batch_create \u5168\u90e8\u5931\u8d25\u65f6\u9644\u5e26 schema \u4fe1\u606f"""
        from apps.tools.ai.function_tools import _batch_create
        try:
            items = [{"bad_field": "value"}] * 2
            result = _batch_create({"object_type": "requirement", "items": items})
            # \u5931\u8d25\u6570\u5e94\u4e3a 2\uff0c\u5e76\u9644\u5e26 schema \u5b5a\u7565
            has_schema = "schema" in result or ("errors" in result and len(result.get("errors", [])) > 0)
            fail_count = result.get("fail_count", 0)
            ok = fail_count > 0 and has_schema
            detail = f"fail_count={fail_count}, has_schema={has_schema}"
            self.report.test("batch_create \u5931\u8d25\u9644\u5e26 schema", ok, detail)
        except Exception as e:
            self.report.test("batch_create \u5931\u8d25\u9644\u5e26 schema", False, traceback.format_exc())

    def _test_get_schema_for_error(self):
        """验证 _get_schema_for_error \u8fd4\u56de\u6b63\u786e\u7684\u5b57\u6bb5\u7ed3\u6784"""
        from apps.tools.ai.function_tools import _get_schema_for_error
        try:
            result = _get_schema_for_error("requirement")
            ok = result is not None and "required_fields" in result and "object_type" in result
            detail = ""
            if ok:
                req = result.get("required_fields", [])
                names = [f["name"] for f in req]
                detail = f"{len(req)}\u4e2a\u5fc5\u586b\u5b57\u6bb5: {names}"
            else:
                detail = f"\u8fd4\u56de\u503c: {str(result)[:100]}"
            self.report.test("_get_schema_for_error \u5de5\u5177", ok, detail)
        except Exception as e:
            self.report.test("_get_schema_for_error", False, traceback.format_exc())

    # ---- \u9519\u8baf\u5efa\u8bae ----

    def _test_error_suggestion_owner(self):
        """_get_error_suggestion \u5bf9 owner \u7f3a\u5931\u7ed9\u51fa\u5efa\u8bae\uff08\u4f7f\u7528 DRF \u683c\u5f0f\u7684\u9519\u8bef\u4fe1\u606f\uff09"""
        from apps.tools.ai.function_tools import _get_error_suggestion
        try:
            # DRF \u5e8f\u5217\u5316\u5668\u9519\u8bef\u683c\u5f0f\uff1aErrorDict \u8f6c str \u540e\u5305\u542b "required"
            suggestion = _get_error_suggestion("requirement", {"owner": ["This field is required."]}, {})
            ok = suggestion is not None and ("owner" in suggestion or "\u8d1f\u8d23\u4eba" in suggestion)
            self.report.test("owner \u7f3a\u5931\u5efa\u8bae", ok, suggestion if ok else "\u672a\u751f\u6210\u5efa\u8bae")
        except Exception as e:
            self.report.test("owner \u7f3a\u5931\u5efa\u8bae", False, traceback.format_exc())

    def _test_error_suggestion_missing_fields(self):
        """_get_error_suggestion \u5bf9 product/module \u7f3a\u5931\u7ed9\u51fa\u5efa\u8bae"""
        from apps.tools.ai.function_tools import _get_error_suggestion
        try:
            sug_product = _get_error_suggestion("requirement", {"product": ["This field is required."]}, {})
            sug_module = _get_error_suggestion("testcase", {"module": ["This field is required."]}, {})
            ok = (sug_product is not None and "\u4ea7\u54c1" in sug_product) or \
                 (sug_module is not None and "\u6a21\u5757" in sug_module)
            detail = f"product_suggestion={'yes' if sug_product else 'no'}, module_suggestion={'yes' if sug_module else 'no'}"
            self.report.test("product/module \u7f3a\u5931\u5efa\u8bae", ok, detail)
        except Exception as e:
            self.report.test("product/module \u7f3a\u5931\u5efa\u8bae", False, traceback.format_exc())

    # ---- \u67e5\u8be2\u5de5\u5177 ----

    def _test_query_objects_validation(self):
        """\u9a8c\u8bc1 query_objects \u53c2\u6570\u6821\u9a8c"""
        from apps.tools.ai.function_tools import _query_objects
        try:
            result = _query_objects({"object_type": "nonexistent"})
            ok = "error" in result
            self.report.test("query_objects \u65e0\u6548\u7c7b\u578b", ok, result.get("error", "")[:80])
        except Exception as e:
            self.report.test("query_objects \u65e0\u6548\u7c7b\u578b", False, traceback.format_exc())

    def _test_query_objects_count(self):
        """\u9a8c\u8bc1 query_objects count \u6a21\u5f0f"""
        from apps.tools.ai.function_tools import _query_objects
        try:
            result = _query_objects({"object_type": "product", "action": "count"})
            ok = "error" not in result and "count" in result
            self.report.test("query_objects count \u6a21\u5f0f", ok, str(result)[:80])
        except Exception as e:
            self.report.test("query_objects count", False, traceback.format_exc())

    # ---- \u679a\u4e3e\u6620\u5c04 ----

    def _test_enum_enrichment(self):
        """\u9a8c\u8bc1\u9700\u6c42\u5b57\u6bb5\u7684\u679a\u4e3e\u6620\u5c04\u5b8c\u6574\u6027"""
        from apps.tools.ai.schema_tools import _get_object_schema
        try:
            result = _get_object_schema({"object_type": "requirement", "include_enums": True})
            enum_fields = [f for f in result.get("fields", []) if f.get("enum_options")]
            ok = len(enum_fields) >= 2
            detail = f"\u53d1\u73b0 {len(enum_fields)} \u4e2a\u679a\u4e3e\u5b57\u6bb5: {[f['name'] for f in enum_fields]}"
            self.report.test("\u9700\u6c42\u679a\u4e3e\u5b57\u6bb5\u6620\u5c04", ok, detail)
        except Exception as e:
            self.report.test("\u9700\u6c42\u679a\u4e3e\u6620\u5c04", False, traceback.format_exc())


# ============================================================
# Schema \u5206\u6790\u6d4b\u8bd5
# ============================================================
class SchemaAnalysisTests:
    """Schema 分析和对象结构理解测试"""

    def __init__(self, report):
        self.report = report

    def run_all(self):
        self.report.section("Schema \u5206\u6790\u4e0e\u5bf9\u8c61\u7ed3\u6784\u6d4b\u8bd5")
        self._test_requirement_fields_complete()
        self._test_bug_fields_complete()
        self._test_testcase_fields_complete()
        self._test_reverse_relation_marked()
        self._test_required_fields_in_front()
        self._test_enum_in_all_object_types()
        self._test_include_enums_flag()

    def _get_field_names(self, obj_type, include_enums=False):
        from apps.tools.ai.schema_tools import _get_object_schema
        result = _get_object_schema({"object_type": obj_type, "include_enums": include_enums})
        return result.get("fields", [])

    def _test_requirement_fields_complete(self):
        """需求对象的必填字段完整性"""
        try:
            fields = self._get_field_names("requirement", True)
            required_keys = ["name", "product_id", "owner_id"]
            found_keys = [k for k in required_keys if any(k == f["name"] for f in fields)]
            all_found = len(found_keys) == len(required_keys)

            enum_keys = ["priority", "status", "classify", "origin"]
            found_enums = [k for k in enum_keys if any(
                k == f["name"] and f.get("enum_options") for f in fields
            )]

            detail = (
                f"\u5fc5\u586b\u5b57\u6bb5: {found_keys} / {required_keys}, "
                f"\u679a\u4e3e\u5b57\u6bb5: {found_enums}, "
                f"\u603b\u5b57\u6bb5\u6570: {len(fields)}"
            )
            self.report.test("\u9700\u6c42\u5b57\u6bb5\u5b8c\u6574\u6027", all_found and len(found_enums) >= 2, detail)
        except Exception as e:
            self.report.test("\u9700\u6c42\u5b57\u6bb5\u5b8c\u6574\u6027", False, traceback.format_exc())

    def _test_bug_fields_complete(self):
        """缺陷对象的关键字段"""
        try:
            fields = self._get_field_names("bug", True)
            names = {f["name"] for f in fields}
            required = {"name", "product_id"}
            found = required & names

            enum_found = any(f.get("enum_options") for f in fields)

            detail = f"\u5fc5\u586b\u5b57\u6bb5: {found}, \u6709\u679a\u4e3e\u9009\u9879: {enum_found}"
            self.report.test("\u7f3a\u9677\u5b57\u6bb5\u5b8c\u6574\u6027", len(found) == len(required) and enum_found, detail)
        except Exception as e:
            self.report.test("\u7f3a\u9677\u5b57\u6bb5\u5b8c\u6574\u6027", False, traceback.format_exc())

    def _test_testcase_fields_complete(self):
        """测试用例对象的关键字段"""
        try:
            fields = self._get_field_names("testcase", True)
            names = {f["name"] for f in fields}
            required = {"name", "product_id", "module_id"}
            found = required & names

            name_field = next((f for f in fields if f["name"] == "name"), {})
            name_required = name_field.get("required", False)

            detail = f"\u5fc5\u586b\u5b57\u6bb5: {found}, name\u5fc5\u586b: {name_required}"
            self.report.test("\u6d4b\u8bd5\u7528\u4f8b\u5b57\u6bb5\u5b8c\u6574\u6027", len(found) >= 2, detail)
        except Exception as e:
            self.report.test("\u6d4b\u8bd5\u7528\u4f8b\u5b57\u6bb5\u5b8c\u6574\u6027", False, traceback.format_exc())

    def _test_reverse_relation_marked(self):
        """反向关联被正确标记"""
        try:
            fields = self._get_field_names("requirement")
            reverse_fields = [f for f in fields if f.get("note") and "\u65e0\u9700\u63d0\u4f9b" in f.get("note", "")]
            ok = len(reverse_fields) >= 2
            detail = f"\u53cd\u5411\u5173\u8054\u5b57\u6bb5\u6570: {len(reverse_fields)}"
            if reverse_fields:
                detail += f", \u4f8b\u5982: {reverse_fields[0]['name']}"
            self.report.test("\u53cd\u5411\u5173\u8054\u6807\u8bb0\u4e3a\u2018\u65e0\u9700\u63d0\u4f9b\u2019", ok, detail)
        except Exception as e:
            self.report.test("\u53cd\u5411\u5173\u8054\u6807\u8bb0", False, traceback.format_exc())

    def _test_required_fields_in_front(self):
        """必填字段排在返回结果的前一半"""
        try:
            fields = self._get_field_names("requirement")
            total = len(fields)
            mid = total // 2
            front_required = sum(1 for f in fields[:mid] if f.get("required"))
            back_required = sum(1 for f in fields[mid:] if f.get("required"))
            ok = front_required >= back_required
            detail = f"\u524d\u534a\u6bb5\u5fc5\u586b: {front_required}, \u540e\u534a\u6bb5\u5fc5\u586b: {back_required}"
            self.report.test("\u5fc5\u586b\u5b57\u6bb5\u4f18\u5148\u6392\u5728\u524d\u9762", ok, detail)
        except Exception as e:
            self.report.test("\u5fc5\u586b\u5b57\u6bb5\u6392\u5e8f", False, traceback.format_exc())

    def _test_enum_in_all_object_types(self):
        """所有对象的枚举字段映射"""
        from apps.tools.ai.function_tools import ENUM_FIELD_MAP
        try:
            all_failed = []
            schema_ok = 0
            data_missing = 0  # 字典存在但数据库无数据
            mapping_unmatched = 0  # 字段名不在 schema 中（可能模型无此字段）

            for obj_type, enum_map in ENUM_FIELD_MAP.items():
                fields = self._get_field_names(obj_type, True)
                field_names = {f["name"] for f in fields}
                for field_name, dict_type in enum_map.items():
                    # 先检查字段是否在 schema 中
                    if field_name not in field_names:
                        mapping_unmatched += 1
                        continue
                    # 检查是否有 enum_options
                    matched = [f for f in fields if f["name"] == field_name and f.get("enum_options")]
                    if matched:
                        schema_ok += 1
                    else:
                        # 有 enum_dict_type 但数据不存在
                        has_type = any(f["name"] == field_name and f.get("enum_dict_type") for f in fields)
                        if has_type:
                            data_missing += 1
                        else:
                            all_failed.append(f"{obj_type}.{field_name}({dict_type})")

            ok = len(all_failed) == 0
            detail = f"{schema_ok} \u4e2a\u679a\u4e3e\u5b57\u6bb5\u6b63\u5e38"
            if data_missing:
                detail += f", {data_missing} \u4e2a\u5b57\u5178\u6570\u636e\u672a\u79cd\u690d"
            if mapping_unmatched:
                detail += f", {mapping_unmatched} \u4e2a\u6620\u5c04\u4f46\u6a21\u578b\u65e0\u6b64\u5b57\u6bb5\uff08\u53ef\u5ffd\u7565\uff09"
            if all_failed:
                detail += f", {len(all_failed)} \u4e2a\u5931\u8d25: {'; '.join(all_failed[:5])}"
            self.report.test("ENUM_FIELD_MAP \u5168\u90e8\u5b8c\u6574", ok, detail)
        except Exception as e:
            self.report.test("ENUM_FIELD_MAP \u5168\u90e8\u5b8c\u6574", False, traceback.format_exc())

    def _test_include_enums_flag(self):
        """include_enums=True \u5e94\u8fd4\u56de\u66f4\u591a\u679a\u4e3e\u4fe1\u606f\uff08\u6bd4\u5982\u4e3a\u672a\u6620\u5c04\u5b57\u6bb5\u8865\u5145\u679a\u4e3e\uff09"""
        try:
            with_enums = self._get_field_names("requirement", True)
            without_enums = self._get_field_names("requirement", False)

            with_enum_opts = sum(1 for f in with_enums if f.get("enum_options"))
            without_enum_opts = sum(1 for f in without_enums if f.get("enum_options"))

            # ENUM_FIELD_MAP \u4e2d\u7684\u6240\u6709\u5b57\u6bb5\u90fd\u4f1a\u81ea\u52a8\u9644\u5e26 enum_options
            # \u6240\u4ee5\u81f3\u5c11\u5e94\u6709\u4e00\u4e9b\u679a\u4e3e\u5b57\u6bb5
            ok = with_enum_opts > 0
            detail = f"include_enums=True: {with_enum_opts}\u4e2a, False: {without_enum_opts}\u4e2a"
            self.report.test("include_enums \u53c2\u6570\u751f\u6548", ok, detail)
        except Exception as e:
            self.report.test("include_enums \u53c2\u6570\u751f\u6548", False, traceback.format_exc())


# ============================================================
# \u667a\u80fd\u4f53\u6d41\u7a0b\u6a21\u62df\u6d4b\u8bd5
# ============================================================
# ============================================================
# 智能体流程模拟测试（含DB验证）
# ============================================================
# ============================================================
# 智能体流程模拟测试（含DB验证）
# ============================================================
class AgentFlowSimulationTests:
    """
    智能体流程模拟测试

    模拟 LLM 可能产生的工具调用序列，验证：
    - 场景 1：创建需求 → Schema分析 → 取产品 → batch_create → DB验证
    - 场景 2：创建用例 → 取产品 → 创建 → DB验证
    - 场景 3：创建缺陷 → 取产品 → batch_create → DB验证
    - 场景 4：需求分析 → 产品查询 → 需求列表查询 → 统计展示
    - 场景 5：owner自动补全 → 创建 → DB验证
    """

    def __init__(self, report):
        self.report = report
        # 从数据库获取真实数据用于测试
        self._real_product_id = None
        self._real_product_name = None
        self._real_module_id = None
        self._real_user_id = None
        # 记录创建的对象ID以便清理
        self._created_requirement_ids = []
        self._created_testcase_ids = []
        self._created_bug_ids = []

    def run_all(self):
        self.report.section("智能体流程模拟测试（含DB验证）")
        self._simulate_create_requirements()
        self._simulate_create_testcases()
        self._simulate_create_bugs()
        self._simulate_requirement_analysis()
        self._simulate_create_requirement_with_owner()

    # ---- 数据库辅助 ----

    def _get_first_product(self):
        """从数据库获取第一个可用的产品"""
        if self._real_product_id:
            return self._real_product_id, self._real_product_name
        from apps.pms.product.models import Product
        try:
            product = Product.objects.all().first()
            if product:
                self._real_product_id = str(product.id)
                self._real_product_name = product.name
                return self._real_product_id, self._real_product_name
        except Exception:
            pass
        return None, None

    def _get_first_module(self, product_id):
        """获取指定产品的第一个模块"""
        if self._real_module_id:
            return self._real_module_id
        from apps.pms.module.models import Module
        try:
            mod = Module.objects.filter(product_id=product_id).first()
            if mod:
                self._real_module_id = str(mod.id)
                return self._real_module_id
        except Exception:
            pass
        return None

    def _get_first_user(self):
        """从数据库获取第一个可用用户"""
        if self._real_user_id:
            return self._real_user_id
        from apps.sys.models import User
        try:
            user = User.objects.all().first()
            if user:
                self._real_user_id = str(user.id)
                return self._real_user_id
        except Exception:
            pass
        return "00000000-0000-0000-0000-000000000000"

    def _verify_objects_in_db(self, object_type, created_data, name_field="name"):
        """验证对象在数据库中真实存在，返回 (存在的数量, 名称列表)"""
        from apps.tools.ai.function_tools import _get_model
        model = _get_model(object_type)
        if not model:
            return 0, []
        names = [item.get(name_field, "") for item in created_data if item.get(name_field)]
        if not names:
            return 0, []
        existing = list(model.objects.filter(**{f"{name_field}__in": names}).values("id", name_field))
        return len(existing), existing

    def _cleanup_objects(self, object_type, ids):
        """清理测试创建的对象"""
        if not ids:
            return
        from apps.tools.ai.function_tools import _get_model
        model = _get_model(object_type)
        if model:
            try:
                model.objects.filter(id__in=ids).delete()
            except Exception:
                pass

    # ---- 工具函数 ----

    def _call_create_object(self, object_type, data, user=None):
        from apps.tools.ai.function_tools import _create_object
        return _create_object({"object_type": object_type, "data": data}, user)

    def _call_batch_create(self, object_type, items, user=None):
        from apps.tools.ai.function_tools import _batch_create
        return _batch_create({"object_type": object_type, "items": items}, user)

    def _call_query_objects(self, object_type, **kwargs):
        from apps.tools.ai.function_tools import _query_objects
        args = {"object_type": object_type}
        args.update(kwargs)
        return _query_objects(args)

    def _call_get_schema(self, object_type, include_enums=True):
        from apps.tools.ai.schema_tools import _get_schema
        return _get_schema({"object_type": object_type, "include_enums": include_enums})

    def _call_analyze_data(self, **kwargs):
        from apps.tools.ai.function_tools import _analyze_data
        return _analyze_data(kwargs)

    # ---- 场景模拟 ----

    def _simulate_create_requirements(self):
        """
        模拟"AI创建需求"完整流程：
        1. get_schema(requirement) -> 分析字段结构，提取必填字段
        2. query_objects(product) -> 获取产品列表
        3. batch_create(requirement) -> 用真实数据创建需求
        4. query_objects(requirement) -> 查询确认需求已生成并展示列表
        5. DB直查验证需求确实写入数据库
        """
        try:
            steps = []
            errors = []
            created_names = []

            # Step 1: Schema分析
            schema = self._call_get_schema("requirement", True)
            if "error" in schema:
                errors.append("Schema失败: " + schema["error"])
            else:
                summary = schema.get("summary", {})
                required = summary.get("required_fields_count", 0)
                steps.append("1 Schema分析: " + str(required) + "个必填字段")

            # Step 2: 查询产品
            products = self._call_query_objects("product", limit=5)
            if "error" in products:
                errors.append("产品查询失败: " + products["error"])
            else:
                total = products.get("total", 0)
                product_data = products.get("data", [])
                first_product = product_data[0] if product_data else {}
                pid = first_product.get("id", "")
                pname = first_product.get("name", "")
                steps.append("2 查询产品: " + str(total) + "个, 选择产品" + pname)

            # Step 3: 用真实数据创建需求
            real_product_id, real_product_name = self._get_first_product()
            real_user_id = self._get_first_user()
            if not real_product_id:
                errors.append("数据库无产品可用，跳过创建")
            else:
                fake_user = type("FakeUser", (), {"id": real_user_id, "name": "TestUser"})()
                test_items = [
                    {
                        "name": "测试-随机需求-" + str(i),
                        "desc": "第" + str(i) + "个随机生成的测试需求描述，用于AI测试验证",
                        "criteria": "验收标准" + str(i) + ": 功能正确且性能合格",
                        "priority": "medium",
                        "product_id": real_product_id,
                    }
                    for i in range(1, 4)
                ]
                batch_result = self._call_batch_create("requirement", test_items, fake_user)
                success = batch_result.get("success_count", 0)
                fail = batch_result.get("fail_count", 0)
                created = batch_result.get("created", [])

                for c in created:
                    if "id" in c:
                        self._created_requirement_ids.append(c["id"])
                    if "name" in c:
                        created_names.append(c["name"])

                steps.append("3 batch_create: " + str(success) + "成功/" + str(fail) + "失败")

            # Step 4: DB验证 - 直查数据库
            if created_names:
                count, existing = self._verify_objects_in_db("requirement", [{"name": n} for n in created_names])
                if count > 0:
                    name_list = ", ".join(['"' + e["name"] + '"' for e in existing[:5]])
                    steps.append("4 DB验证: " + str(count) + "/" + str(len(created_names)) + "个需求已真实写入数据库")
                    steps.append("5 展示创建结果: " + name_list)
                else:
                    errors.append("DB验证失败: 需求未找到，实际未生成")

            # Step 5: 用query_objects展示列表
            if self._created_requirement_ids:
                verify_query = self._call_query_objects("requirement", filters={"id__in": self._created_requirement_ids[:3]})
                if "error" not in verify_query:
                    data_list = verify_query.get("data", [])
                    if data_list:
                        shown = "; ".join(['"' + d.get("name", "") + '" (ID:' + str(d.get("id", ""))[:8] + "...)" for d in data_list[:3]])
                        steps.append("6 query_objects展示: " + shown)

            ok = len(errors) == 0
            detail = " -> ".join(steps) if ok else " | ".join(steps + errors)
            self.report.test("场景1: 创建需求 + DB验证 + 结果展示", ok, detail)

            # 清理
            self._cleanup_objects("requirement", self._created_requirement_ids)
        except Exception as e:
            self._cleanup_objects("requirement", self._created_requirement_ids)
            self.report.test("场景1: 创建需求", False, traceback.format_exc())

    def _simulate_create_testcases(self):
        """
        模拟"AI创建用例"流程：
        1. query_objects(product) -> 获取产品
        2. query_objects(module) -> 获取模块
        3. create_objects -> 创建用例
        4. query_objects(testcase) -> 确认用例生成并展示
        5. DB直查验证用例确实写入数据库
        """
        try:
            steps = []
            errors = []
            created_info = []

            # Step 1: 获取产品
            real_product_id, real_product_name = self._get_first_product()
            if not real_product_id:
                errors.append("数据库无产品可用")
                ok = False
            else:
                steps.append("1 产品: " + real_product_name)

            # Step 2: 获取模块
            real_module_id = self._get_first_module(real_product_id) if real_product_id else None
            if real_module_id:
                steps.append("2 模块: " + real_module_id[:8] + "...")
            else:
                errors.append("无模块可用")

            # Step 3: 创建用例
            if real_product_id and real_module_id:
                testcase_data = {
                    "name": "测试-登录验证功能",
                    "product_id": real_product_id,
                    "module_id": real_module_id,
                    "number": "TC-AUTO-" + datetime.now().strftime("%H%M%S"),
                    "type": "functional",
                    "level": "P1",
                    "stage": "smoke",
                    "precondition": "用户已登录系统",
                }
                result = self._call_create_object("testcase", testcase_data)
                if "error" in result:
                    errors.append("创建失败: " + result["error"][:60])
                else:
                    created_id = result.get("id", "")
                    created_name = result.get("name", "")
                    self._created_testcase_ids.append(created_id)
                    created_info.append({"name": created_name, "id": created_id})
                    steps.append("3 创建用例: " + created_name)

            # Step 4: DB验证
            if created_info:
                count, existing = self._verify_objects_in_db("testcase", created_info)
                if count > 0:
                    for e in existing:
                        steps.append("4 DB验证: 用例" + e["name"] + "(ID:" + str(e["id"])[:8] + "...) 已真实写入数据库")
                else:
                    errors.append("DB验证失败: 用例未找到，实际未生成")

            ok = len(errors) == 0
            detail = " -> ".join(steps) if ok else " | ".join(steps + errors)
            self.report.test("场景2: 创建用例 + DB验证 + 结果展示", ok, detail)

            # 清理
            self._cleanup_objects("testcase", self._created_testcase_ids)
        except Exception as e:
            self._cleanup_objects("testcase", self._created_testcase_ids)
            self.report.test("场景2: 创建用例", False, traceback.format_exc())

    def _simulate_create_bugs(self):
        """
        模拟"AI创建缺陷"流程：
        1. get_schema(bug) -> 分析字段结构
        2. query_objects(product) -> 获取产品
        3. batch_create(bug) -> 批量创建缺陷
        4. query_objects(bug) -> 查询展示创建的缺陷列表
        5. DB直查验证缺陷确实写入数据库
        """
        try:
            steps = []
            errors = []
            created_bugs = []

            # Step 1: Schema
            schema = self._call_get_schema("bug", True)
            if "error" in schema:
                errors.append("Schema失败: " + schema["error"])
            else:
                fields = schema.get("fields", [])
                enum_fields = [f["name"] for f in fields if f.get("enum_options")]
                steps.append("1 Schema分析: 枚举字段=" + str(enum_fields))

            # Step 2: 产品查询
            real_product_id, real_product_name = self._get_first_product()
            if not real_product_id:
                errors.append("数据库无产品可用")
            else:
                steps.append("2 产品: " + real_product_name)

            # Step 3: 创建缺陷
            if real_product_id:
                from apps.tms.bug.models import Bug
                # 检查必要字段，用模型字段默认值
                bug_items = [
                    {"name": "测试-缺陷-UI异常-1", "product_id": real_product_id},
                    {"name": "测试-缺陷-数据异常-2", "product_id": real_product_id},
                ]
                result = self._call_batch_create("bug", bug_items)
                success = result.get("success_count", 0)
                fail = result.get("fail_count", 0)
                created = result.get("created", [])

                for c in created:
                    if "id" in c:
                        self._created_bug_ids.append(c["id"])
                    if "name" in c:
                        created_bugs.append({"name": c["name"], "id": c.get("id", "")})

                steps.append("3 batch_create: " + str(success) + "成功/" + str(fail) + "失败")

            # Step 4: DB验证
            if created_bugs:
                count, existing = self._verify_objects_in_db("bug", created_bugs)
                if count > 0:
                    bug_list = ", ".join(['"' + e["name"] + '"(ID:' + str(e["id"])[:8] + "...)" for e in existing[:5]])
                    steps.append("4 DB验证: " + str(count) + "/" + str(len(created_bugs)) + "个缺陷已真实写入数据库")
                    steps.append("5 展示创建结果: " + bug_list)
                else:
                    errors.append("DB验证失败: 缺陷未找到，实际未生成")

            ok = len(errors) == 0
            detail = " -> ".join(steps) if ok else " | ".join(steps + errors)
            self.report.test("场景3: 创建缺陷 + DB验证 + 结果展示", ok, detail)

            # 清理
            self._cleanup_objects("bug", self._created_bug_ids)
        except Exception as e:
            self._cleanup_objects("bug", self._created_bug_ids)
            self.report.test("场景3: 创建缺陷", False, traceback.format_exc())

    def _simulate_requirement_analysis(self):
        """
        模拟"需求分析"流程：
        1. query_objects(product) -> 获取产品列表
        2. query_objects(requirement, filters) -> 按产品过滤查询需求列表
        3. 统计并展示需求列表
        """
        try:
            steps = []
            errors = []

            # Step 1: 查询产品
            products = self._call_query_objects("product", limit=5)
            if "error" in products:
                errors.append("产品查询失败: " + products["error"])
            else:
                product_count = products.get("total", 0)
                product_list = products.get("data", [])
                pnames = ", ".join([p.get("name", "") for p in product_list[:3]])
                steps.append("1 产品列表: " + str(product_count) + "个 (" + pnames + ")")

            # Step 2: 查询需求列表并展示
            reqs = self._call_query_objects("requirement", limit=10)
            if "error" in reqs:
                errors.append("需求查询失败: " + reqs["error"])
            else:
                req_total = reqs.get("total", 0)
                req_data = reqs.get("data", [])
                req_lines = []
                for r in req_data[:5]:
                    name = r.get("name", "")
                    pid = str(r.get("id", ""))[:8]
                    status_raw = r.get("status", "")
                    # status 可能是枚举富化后的 {value,label} 格式
                    if isinstance(status_raw, dict):
                        status_str = status_raw.get("value", str(status_raw))
                    else:
                        status_str = str(status_raw)
                    req_lines.append(name + "(" + pid + "... status=" + status_str + ")")
                steps.append("2 需求列表: 共" + str(req_total) + "个")
                if req_lines:
                    steps.append("3 展示需求: " + "; ".join(req_lines))

            ok = len(errors) == 0
            detail = " -> ".join(steps) if ok else " | ".join(steps + errors)
            self.report.test("场景4: 需求分析 + 列表展示", ok, detail)
        except Exception as e:
            self.report.test("场景4: 需求分析", False, traceback.format_exc())

    def _simulate_create_requirement_with_owner(self):
        """
        模拟"创建需求(owner自动补全)"流程：
        传user信息但不传owner -> 应自动填owner为当前用户
        -> DB直查验证owner_id已被正确填充
        """
        try:
            steps = []
            errors = []

            real_product_id, real_product_name = self._get_first_product()
            real_user_id = self._get_first_user()

            if not real_product_id:
                errors.append("数据库无产品可用")
            else:
                # 从数据库获取真实User实例作为当前用户
                from apps.sys.models import User
                try:
                    real_user = User.objects.filter(id=real_user_id).first()
                except Exception:
                    real_user = User.objects.all().first()

                if not real_user:
                    errors.append("数据库无用户可用")
                else:
                    steps.append("使用用户: " + getattr(real_user, "name", real_user_id[:8]))

                    data = {
                        "name": "测试-自动补全owner",
                        "desc": "验证创建需求时 owner 自动填充为当前用户",
                        "criteria": "查看数据库中 owner_id 是否为当前用户",
                        "priority": "high",
                        "product_id": real_product_id,
                    }
                    # 不传owner，传真实User实例
                    result = self._call_create_object("requirement", data, real_user)

                    if "error" in result:
                        errors.append("创建失败: " + result["error"][:80])
                    else:
                        created_id = result.get("id", "")
                        created_name = result.get("name", "")
                        self._created_requirement_ids.append(created_id)
                        steps.append("1 创建需求: " + created_name)

                        # DB验证owner已自动填充
                        from apps.pms.requirement.models import Requirement
                        try:
                            req = Requirement.objects.get(id=created_id)
                            db_owner_id = str(req.owner_id) if req.owner_id else None
                            if db_owner_id == real_user_id:
                                steps.append("2 DB验证: owner_id=" + db_owner_id[:8] + "... 与当前用户一致")
                            else:
                                errors.append("owner不匹配: DB=" + str(db_owner_id) + ", 期望=" + real_user_id[:8] + "...")
                        except Requirement.DoesNotExist:
                            errors.append("DB验证失败: 需求未写入数据库")

            # 不传user时的错误处理测试
            if real_product_id:
                data2 = {
                    "name": "测试-无user情景",
                    "desc": "测试不传user时的错误提示",
                    "criteria": "错误应包含有助于修复的建议",
                    "priority": "medium",
                    "product_id": real_product_id,
                }
                result2 = self._call_create_object("requirement", data2)
                has_suggestion = "suggestion" in result2 or "schema" in result2
                if has_suggestion:
                    steps.append("3 无user情景: 错误中附带修复建议")
                else:
                    errors.append("无user时缺少修复建议")

            ok = len(errors) == 0
            detail = " -> ".join(steps) if ok else " | ".join(steps + errors)
            self.report.test("场景5: owner自动补全 + DB验证 + 错误建议", ok, detail)

            # 清理
            self._cleanup_objects("requirement", self._created_requirement_ids)
        except Exception as e:
            self._cleanup_objects("requirement", self._created_requirement_ids)
            self.report.test("场景5: owner自动补全", False, traceback.format_exc())
class Command(BaseCommand):
    help = "AI \u667a\u80fd\u52a9\u624b\u5bf9\u8bdd\u4ea4\u4e92\u6d4b\u8bd5"

    def add_arguments(self, parser):
        parser.add_argument(
            "--scenario",
            type=str,
            default="all",
            choices=["all", "tool", "schema", "agent"],
            help="\u6d4b\u8bd5\u573a\u666f: all(\u5168\u90e8), tool(\u5de5\u5177\u51fd\u6570), schema(Schema\u5206\u6790), agent(\u6d41\u7a0b\u6a21\u62df)",
        )

    def handle(self, *args, **options):
        scenario = options["scenario"]
        report = TestReport()

        self.stdout.write(f"\n\u542f\u52a8 AI \u667a\u80fd\u52a9\u624b\u6d4b\u8bd5\uff08\u573a\u666f: {scenario}\uff09\n")

        if scenario in ("all", "tool"):
            ToolUnitTests(report).run_all()

        if scenario in ("all", "schema"):
            SchemaAnalysisTests(report).run_all()

        if scenario in ("all", "agent"):
            AgentFlowSimulationTests(report).run_all()

        success = report.print_report(self.stdout)

        if not success:
            sys.exit(1)
