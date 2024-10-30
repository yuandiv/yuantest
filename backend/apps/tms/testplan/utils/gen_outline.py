import os
import io
from docx import Document
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml.ns import qn
from docx.oxml import OxmlElement
from application.settings import STATIC_ROOT
from django.http import FileResponse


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
    title_case_name = (
        params.get("titleCaseName") if params.get("titleCaseName") else "用例名称"
    )
    if params.get("hasCaseName"):
        row_titles.append(title_case_name)
    title_case_module = (
        params.get("titleCaseModule") if params.get("titleCaseModule") else "模块名称"
    )
    if params.get("hasCaseModule"):
        row_titles.append(title_case_module)
    title_case_desc = (
        params.get("titleCaseDesc") if params.get("titleCaseDesc") else "测试说明"
    )
    if params.get("hasCaseDesc"):
        row_titles.append(title_case_desc)
    title_case_prec = (
        params.get("titleCasePrec") if params.get("titleCasePrec") else "预置条件"
    )
    if params.get("hasCasePrec"):
        row_titles.append(title_case_prec)
    title_case_steps = (
        params.get("titleCaseSteps") if params.get("titleCaseSteps") else "测试步骤"
    )
    if params.get("hasCaseSteps"):
        row_titles.append(title_case_steps)
    title_case_exps = (
        params.get("titleCaseExps") if params.get("titleCaseExps") else "预期结果"
    )
    if params.get("hasCaseExps"):
        row_titles.append(title_case_exps)
    title_case_actuals = (
        params.get("titleCaseActuals") if params.get("titleCaseActuals") else "实际结果"
    )
    if params.get("hasCaseActuals"):
        row_titles.append(title_case_actuals)
    title_case_conclusion = (
        params.get("titleCaseConclusion")
        if params.get("titleCaseConclusion")
        else "测试结论"
    )
    if params.get("hasCaseConclusion"):
        row_titles.append(title_case_conclusion)

    table = doc.add_table(rows=len(row_titles), cols=4)

    for i, title in enumerate(row_titles):
        table.cell(i, 0).text = title
        table.cell(i, 1).merge(table.cell(i, 3))
        table.cell(i, 0).paragraphs[0].runs[0].bold = True
        table.cell(i, 0).paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.CENTER

    details = [
        testcase.get("name", ""),
        testcase.get("module", ""),
        testcase.get("description", ""),
        testcase.get("precondition", ""),
        handle_steps(testcase.get("steps", []), "step"),
        handle_steps(testcase.get("steps", []), "exp"),
        handle_steps(testcase.get("steps", []), "result"),
        "通过",
    ]

    for i, detail in enumerate(details):
        table.cell(i, 1).text = detail if detail else ""
        # 获取单元格的段落并设置对齐方式为左对齐
        for paragraph in table.cell(i, 1).paragraphs:
            paragraph.alignment = WD_ALIGN_PARAGRAPH.LEFT

    set_table_borders(table)


def generate_outline(title="测试大纲", dataset=[], params={}):
    """基于给定数据集生成文档大纲"""
    doc_path = os.path.join(STATIC_ROOT, "template_outline.docx")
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
