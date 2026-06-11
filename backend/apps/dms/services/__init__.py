# -*- coding: utf-8 -*-

import os
import logging

logger = logging.getLogger(__name__)


def parse_file(file_path: str) -> str:
    """
    解析文件内容为纯文本
    支持 PDF/DOCX/PPTX/XLSX/TXT/MD/CSV/JSON
    """
    ext = os.path.splitext(file_path)[1].lower()
    parsers = {
        '.pdf': _parse_pdf,
        '.docx': _parse_docx,
        '.pptx': _parse_pptx,
        '.xlsx': _parse_xlsx,
        '.txt': _parse_text,
        '.md': _parse_text,
        '.csv': _parse_text,
        '.json': _parse_text,
        '.html': _parse_text,
        '.htm': _parse_text,
        '.xml': _parse_text,
        '.yaml': _parse_text,
        '.yml': _parse_text,
        '.ini': _parse_text,
        '.conf': _parse_text,
        '.log': _parse_text,
    }
    parser = parsers.get(ext)
    if not parser:
        logger.warning(f"不支持的文件格式: {ext}")
        return ""
    try:
        return parser(file_path)
    except Exception as e:
        logger.error(f"解析文件失败 [{file_path}]: {e}")
        return ""


def _parse_pdf(file_path: str) -> str:
    """解析 PDF 文件"""
    try:
        import fitz
    except ImportError:
        logger.error("PyMuPDF 未安装，无法解析 PDF。请运行: pip install PyMuPDF")
        return ""

    text_parts = []
    doc = fitz.open(file_path)
    for page_num, page in enumerate(doc):
        text = page.get_text()
        if text.strip():
            text_parts.append(f"--- 第 {page_num + 1} 页 ---\n{text}")
    doc.close()
    return "\n\n".join(text_parts)


def _parse_docx(file_path: str) -> str:
    """解析 DOCX 文件"""
    try:
        from docx import Document
    except ImportError:
        logger.error("python-docx 未安装，无法解析 DOCX。请运行: pip install python-docx")
        return ""

    doc = Document(file_path)
    text_parts = []
    for para in doc.paragraphs:
        if para.text.strip():
            text_parts.append(para.text)

    # 解析表格
    for table in doc.tables:
        for row in table.rows:
            row_text = " | ".join(cell.text.strip() for cell in row.cells)
            if row_text.strip(" |"):
                text_parts.append(row_text)

    return "\n".join(text_parts)


def _parse_pptx(file_path: str) -> str:
    """解析 PPTX 文件"""
    try:
        from pptx import Presentation
    except ImportError:
        logger.error("python-pptx 未安装，无法解析 PPTX。请运行: pip install python-pptx")
        return ""

    prs = Presentation(file_path)
    text_parts = []
    for slide_num, slide in enumerate(prs.slides):
        slide_texts = []
        for shape in slide.shapes:
            if shape.has_text_frame:
                for para in shape.text_frame.paragraphs:
                    if para.text.strip():
                        slide_texts.append(para.text)
            if shape.has_table:
                for row in shape.table.rows:
                    row_text = " | ".join(cell.text.strip() for cell in row.cells)
                    if row_text.strip(" |"):
                        slide_texts.append(row_text)
        if slide_texts:
            text_parts.append(f"--- 幻灯片 {slide_num + 1} ---\n" + "\n".join(slide_texts))
    return "\n\n".join(text_parts)


def _parse_xlsx(file_path: str) -> str:
    """解析 XLSX 文件"""
    try:
        from openpyxl import load_workbook
    except ImportError:
        logger.error("openpyxl 未安装，无法解析 XLSX。请运行: pip install openpyxl")
        return ""

    wb = load_workbook(file_path, read_only=True, data_only=True)
    text_parts = []
    for sheet_name in wb.sheetnames:
        ws = wb[sheet_name]
        sheet_texts = []
        for row in ws.iter_rows(values_only=True):
            row_text = " | ".join(str(cell) if cell is not None else "" for cell in row)
            if row_text.strip(" |"):
                sheet_texts.append(row_text)
        if sheet_texts:
            text_parts.append(f"--- 工作表: {sheet_name} ---\n" + "\n".join(sheet_texts))
    wb.close()
    return "\n\n".join(text_parts)


def _parse_text(file_path: str) -> str:
    """解析纯文本文件"""
    encodings = ['utf-8', 'gbk', 'gb2312', 'latin-1']
    for encoding in encodings:
        try:
            with open(file_path, 'r', encoding=encoding) as f:
                return f.read()
        except (UnicodeDecodeError, UnicodeError):
            continue
    return ""


def strip_html(html_content: str) -> str:
    """
    将 HTML 内容转换为纯文本（用于在线文档）
    """
    try:
        from bs4 import BeautifulSoup
        soup = BeautifulSoup(html_content, 'html.parser')
        return soup.get_text(separator='\n', strip=True)
    except ImportError:
        # 简单的 HTML 标签去除
        import re
        text = re.sub(r'<[^>]+>', '', html_content)
        text = re.sub(r'\s+', ' ', text)
        return text.strip()
