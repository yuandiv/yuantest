# -*- coding: utf-8 -*-
"""
文档解析器
支持 txt/md/docx/pdf/xlsx/csv 格式的文档解析
"""

import csv
import io
import json
import logging
from pathlib import Path

logger = logging.getLogger(__name__)


class DocumentParser:
    """统一文档解析器"""

    SUPPORTED_EXTENSIONS = {'.txt', '.md', '.docx', '.pdf', '.xlsx', '.xls', '.csv', '.json'}

    def parse(self, file) -> dict:
        """
        根据文件类型自动选择解析器

        Args:
            file: Django UploadedFile 对象

        Returns:
            dict: {
                "file_type": "structured" | "unstructured",
                "filename": str,
                "content": str,          # 非结构化文件的纯文本
                "rows": list,            # 结构化文件的数据行
                "headers": list,         # 结构化文件的列头
                "raw_text": str,         # 原始文本（用于 AI 提取）
            }
        """
        ext = Path(file.name).suffix.lower()
        if ext not in self.SUPPORTED_EXTENSIONS:
            raise ValueError(f"不支持的文件类型: {ext}，支持的类型: {', '.join(sorted(self.SUPPORTED_EXTENSIONS))}")

        structured_extensions = {'.xlsx', '.xls', '.csv', '.json'}
        file_type = "structured" if ext in structured_extensions else "unstructured"

        result = {
            "file_type": file_type,
            "filename": file.name,
            "content": "",
            "rows": [],
            "headers": [],
            "raw_text": "",
        }

        if file_type == "structured":
            self._parse_structured(file, ext, result)
        else:
            self._parse_unstructured(file, ext, result)

        return result

    def _parse_structured(self, file, ext: str, result: dict):
        """解析结构化文件（xlsx/xls/csv/json）"""
        if ext == '.json':
            self._parse_json(file, result)
        elif ext == '.csv':
            self._parse_csv(file, result)
        elif ext in ('.xlsx', '.xls'):
            self._parse_excel(file, result)

    def _parse_unstructured(self, file, ext: str, result: dict):
        """解析非结构化文件（txt/md/docx/pdf）"""
        if ext in ('.txt', '.md'):
            self._parse_text(file, result)
        elif ext == '.docx':
            self._parse_docx(file, result)
        elif ext == '.pdf':
            self._parse_pdf(file, result)

    # ===== 非结构化文件解析 =====

    def _parse_text(self, file, result: dict):
        """解析纯文本文件"""
        content = file.read().decode('utf-8', errors='replace')
        result["content"] = content
        result["raw_text"] = content

    def _parse_docx(self, file, result: dict):
        """解析 Word 文档"""
        try:
            from docx import Document
            doc = Document(io.BytesIO(file.read()))
            paragraphs = [para.text for para in doc.paragraphs if para.text.strip()]
            # 提取表格内容
            tables_text = []
            for table in doc.tables:
                for row in table.rows:
                    row_text = " | ".join(cell.text.strip() for cell in row.cells)
                    if row_text.strip(" |"):
                        tables_text.append(row_text)

            content = "\n".join(paragraphs)
            if tables_text:
                content += "\n\n--- 表格内容 ---\n" + "\n".join(tables_text)

            result["content"] = content
            result["raw_text"] = content
        except ImportError:
            raise ImportError("请安装 python-docx: pip install python-docx")

    def _parse_pdf(self, file, result: dict):
        """解析 PDF 文档"""
        try:
            from PyPDF2 import PdfReader
            reader = PdfReader(io.BytesIO(file.read()))
            pages = []
            for page in reader.pages:
                text = page.extract_text()
                if text:
                    pages.append(text)
            content = "\n\n".join(pages)
            result["content"] = content
            result["raw_text"] = content
        except ImportError:
            raise ImportError("请安装 PyPDF2: pip install PyPDF2")

    # ===== 结构化文件解析 =====

    def _parse_csv(self, file, result: dict):
        """解析 CSV 文件"""
        content = file.read().decode('utf-8', errors='replace')
        # 替换制表符为逗号（与现有导入逻辑一致）
        content = content.replace("\t", ",")
        reader = csv.reader(io.StringIO(content))
        rows = list(reader)

        if rows:
            result["headers"] = [h.strip() for h in rows[0]]
            result["rows"] = [
                {result["headers"][i]: cell.strip() for i, cell in enumerate(row) if i < len(result["headers"])}
                for row in rows[1:] if any(cell.strip() for cell in row)
            ]
        result["raw_text"] = content

    def _parse_json(self, file, result: dict):
        """解析 JSON 文件"""
        content = file.read().decode('utf-8', errors='replace')
        data = json.loads(content)

        if isinstance(data, list) and len(data) > 0:
            if isinstance(data[0], dict):
                result["headers"] = list(data[0].keys())
                result["rows"] = data
            else:
                # 简单列表，当作单列
                result["headers"] = ["name"]
                result["rows"] = [{"name": item} for item in data]
        elif isinstance(data, dict):
            result["headers"] = list(data.keys())
            result["rows"] = [data]

        result["raw_text"] = json.dumps(data, ensure_ascii=False, indent=2)

    def _parse_excel(self, file, result: dict):
        """解析 Excel 文件（xlsx/xls）"""
        try:
            from openpyxl import load_workbook
            wb = load_workbook(io.BytesIO(file.read()), read_only=True)
            ws = wb.active

            rows = list(ws.iter_rows(values_only=True))
            if rows:
                result["headers"] = [str(h).strip() if h else "" for h in rows[0]]
                for row in rows[1:]:
                    row_dict = {}
                    for i, cell in enumerate(row):
                        if i < len(result["headers"]):
                            row_dict[result["headers"][i]] = str(cell).strip() if cell is not None else ""
                    if any(v for v in row_dict.values()):
                        result["rows"].append(row_dict)

            # 生成原始文本
            text_lines = []
            for row_dict in result["rows"]:
                line = " | ".join(f"{k}: {v}" for k, v in row_dict.items() if v)
                if line:
                    text_lines.append(line)
            result["raw_text"] = "\n".join(text_lines)

            wb.close()
        except ImportError:
            raise ImportError("请安装 openpyxl: pip install openpyxl")

    @staticmethod
    def match_template(headers: list, template_fields: tuple) -> dict:
        """
        将文件列头与导入模板字段进行匹配

        Args:
            headers: 文件的列头列表
            template_fields: 模板字段元组

        Returns:
            dict: {
                "matched": bool,
                "field_mapping": {file_header: template_field},
                "matched_fields": list,
                "missing_fields": list,
                "extra_fields": list,
            }
        """
        # 精确匹配
        field_mapping = {}
        matched_fields = []
        extra_fields = []

        # 字段别名映射
        field_aliases = {
            "name": ["需求名称", "名称", "标题", "需求标题", "requirement name"],
            "product": ["产品", "产品名称", "所属产品", "product"],
            "module": ["模块", "模块名称", "所属模块", "module"],
            "owner": ["负责人", "需求负责人", "owner"],
            "priority": ["优先级", "priority"],
            "origin": ["来源", "需求来源", "origin"],
            "classify": ["分类", "需求分类", "类别", "classify"],
            "desc": ["描述", "需求描述", "详细描述", "description"],
            "criteria": ["验收标准", "验收条件", "验收", "acceptance criteria"],
            "remark": ["备注", "说明", "remark", "note"],
        }

        remaining_headers = list(headers)

        for header in headers:
            header_lower = header.lower().strip()
            matched = False

            # 1. 精确匹配模板字段名
            if header in template_fields:
                field_mapping[header] = header
                matched_fields.append(header)
                remaining_headers.remove(header)
                matched = True
                continue

            # 2. 别名匹配
            for field, aliases in field_aliases.items():
                if field in template_fields and header_lower in [a.lower() for a in aliases]:
                    field_mapping[header] = field
                    matched_fields.append(field)
                    remaining_headers.remove(header)
                    matched = True
                    break

            if not matched:
                extra_fields.append(header)

        missing_fields = [f for f in template_fields if f not in matched_fields]

        return {
            "matched": len(matched_fields) > 0,
            "field_mapping": field_mapping,
            "matched_fields": matched_fields,
            "missing_fields": missing_fields,
            "extra_fields": extra_fields,
        }
