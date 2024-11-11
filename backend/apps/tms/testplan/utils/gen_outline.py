import os
import io
from docx import Document
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml.ns import qn
from docx.oxml import OxmlElement
from application.settings import BASE_DIR
from django.http import FileResponse
from pathlib import Path


def set_table_borders(table, color="000000", size=9, style="single"):
    """设置表格的边框样式"""
    tblPr = table._tbl.tblPr
    tblBorders = OxmlElement("w:tblBorders")
    for edge in ["top", "bottom", "left", "right", "insideH", "insideV"]:
        border = OxmlElement(f"w:{edge}")
        border.set(qn("w:color"), color)
        border.set(qn("w:sz"), str(size))
        border.set(qn("w:val"), style)
        tblBorders.append(border)
    if tblPr is None:
        tblPr = OxmlElement("w:tblPr")
        table._tbl.tblPr = tblPr
    tblPr.insert(0, tblBorders)


def handle_steps(steps, type="step"):
    """从步骤数据生成文本内容"""
    return "\n".join(f"{step.get('id')}.{step.get(type, '')}" for step in steps)


def create_test_case_table(doc, testcase, params):
    """根据给定的测试用例数据创建测试用例表格"""
    row_titles = []
    row_details = []

    if params.get("hasCaseName") == "0":
        title_case_name = (
            params.get("titleCaseName") if params.get("titleCaseName") else "用例名称"
        )
        row_titles.append(title_case_name)
        row_details.append(testcase.get("name", ""))

    if params.get("hasCaseModule") == "0":
        title_case_module = (
            params.get("titleCaseModule")
            if params.get("titleCaseModule")
            else "模块名称"
        )
        row_titles.append(title_case_module)
        row_details.append(testcase.get("module", ""))

    if params.get("hasCaseDesc") == "0":
        title_case_desc = (
            params.get("titleCaseDesc") if params.get("titleCaseDesc") else "测试说明"
        )
        row_titles.append(title_case_desc)
        row_details.append(testcase.get("description", ""))

    if params.get("hasCasePrec") == "0":
        title_case_prec = (
            params.get("titleCasePrec") if params.get("titleCasePrec") else "预置条件"
        )
        row_titles.append(title_case_prec)
        row_details.append(testcase.get("precondition", ""))

    if params.get("hasCaseSteps") == "0":
        title_case_steps = (
            params.get("titleCaseSteps") if params.get("titleCaseSteps") else "测试步骤"
        )
        row_titles.append(title_case_steps)
        row_details.append(handle_steps(testcase.get("steps", []), "step"))

    if params.get("hasCaseExps") == "0":
        title_case_exps = (
            params.get("titleCaseExps") if params.get("titleCaseExps") else "预期结果"
        )
        row_titles.append(title_case_exps)
        row_details.append(handle_steps(testcase.get("steps", []), "exp"))

    if params.get("hasCaseActuals") == "0":
        title_case_actuals = (
            params.get("titleCaseActuals")
            if params.get("titleCaseActuals")
            else "实际结果"
        )
        row_titles.append(title_case_actuals)
        row_details.append(handle_steps(testcase.get("steps", []), "result"))

    if params.get("hasCaseConclusion") == "0":
        title_case_conclusion = (
            params.get("titleCaseConclusion")
            if params.get("titleCaseConclusion")
            else "测试结论"
        )
        row_titles.append(title_case_conclusion)
        row_details.append("通过")

    table = doc.add_table(rows=len(row_titles), cols=4)

    for i, title in enumerate(row_titles):
        table.cell(i, 0).text = title
        table.cell(i, 1).merge(table.cell(i, 3))
        table.cell(i, 0).paragraphs[0].runs[0].bold = True
        table.cell(i, 0).paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.CENTER

    for i, detail in enumerate(row_details):
        table.cell(i, 1).text = detail if detail else ""
        # 获取单元格的段落并设置对齐方式为左对齐
        for paragraph in table.cell(i, 1).paragraphs:
            paragraph.alignment = WD_ALIGN_PARAGRAPH.LEFT

    set_table_borders(table)


def replace_text_in_paragraphs(paragraphs, replacements):
    for paragraph in paragraphs:
        if paragraph.text:
            for old, new in replacements.items():
                paragraph.text = paragraph.text.replace(old, new)


def replace_text_in_tables(tables, replacements):
    for table in tables:
        for row in table.rows:
            for cell in row.cells:
                for paragraph in cell.paragraphs:
                    if paragraph.text:
                        for old, new in replacements.items():
                            paragraph.text = paragraph.text.replace(old, new)


def generate_outline(title="测试大纲", dataset=[], params={}):
    """基于给定数据集生成文档大纲"""
    doc_path = BASE_DIR.joinpath(Path(params.get("template")).relative_to("/"))
    doc = Document(doc_path)
    doc._body.clear_content()

    heading = doc.add_heading(title, 0)
    heading.alignment = WD_ALIGN_PARAGRAPH.CENTER

    for data in dataset:
        doc.add_heading(data.get("name", "默认名称"), level=1)
        for requirement in data.get("children", []):
            doc.add_heading(requirement.get("name", "默认需求"), level=2)
            for testcase in requirement.get("children", []):
                doc.add_heading(testcase.get("name", "默认测试用例"), level=3)
                create_test_case_table(doc, testcase, params)

    file_stream = io.BytesIO()
    doc.save(file_stream)
    file_stream.seek(0)

    response = FileResponse(file_stream, as_attachment=True, filename=f"{title}.docx")
    return response
