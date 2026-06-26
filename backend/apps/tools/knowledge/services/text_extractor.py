# -*- coding: utf-8 -*-
"""
文本提取器
从不同来源提取文本内容（独立模块，不依赖 DMS）
"""

import logging
import os
import re

logger = logging.getLogger(__name__)


def strip_html(html_text: str) -> str:
    """将 HTML 转为纯文本（自包含实现，不依赖 DMS）"""
    text = html_text
    text = re.sub(r'<script[^>]*>.*?</script>', '', text, flags=re.DOTALL | re.IGNORECASE)
    text = re.sub(r'<style[^>]*>.*?</style>', '', text, flags=re.DOTALL | re.IGNORECASE)
    for tag in ('br', 'p', 'div', 'tr', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'li', 'table'):
        text = re.sub(rf'<{tag}[^>]*>', '\n', text, flags=re.IGNORECASE)
        text = re.sub(rf'</{tag}>', '\n', text, flags=re.IGNORECASE)
    text = re.sub(r'<[^>]+>', '', text)
    text = text.replace('&nbsp;', ' ').replace('&amp;', '&').replace('&lt;', '<').replace('&gt;', '>').replace('&quot;', '"')
    text = re.sub(r'\n\s*\n', '\n', text)
    return text.strip()


def extract_from_file(file_path: str, original_name: str) -> dict:
    """从上传文件提取文本"""
    ext = os.path.splitext(original_name)[1].lower()
    content = ""

    try:
        if ext in ('.txt', '.md', '.py', '.js', '.ts', '.vue', '.html', '.css', '.json', '.xml', '.yaml', '.yml', '.log', '.csv', '.sql', '.sh', '.bat', '.ini', '.cfg', '.conf'):
            # 纯文本类文件
            with open(file_path, 'r', encoding='utf-8', errors='replace') as f:
                content = f.read()
        elif ext == '.pdf':
            content = _extract_pdf(file_path)
        elif ext == '.docx':
            content = _extract_docx(file_path)
        elif ext == '.doc':
            content = _extract_doc(file_path)
        else:
            return {"error": f"不支持的文件类型: {ext}，支持: .txt .md .pdf .docx .json .csv 等"}
    except Exception as e:
        return {"error": f"文件解析失败: {e}"}

    if not content.strip():
        return {"error": "文件内容为空或无法提取文本"}

    return {
        "title": original_name,
        "content": content,
    }


def _extract_pdf(file_path: str) -> str:
    """提取 PDF 文本"""
    try:
        import PyPDF2
        text_parts = []
        with open(file_path, 'rb') as f:
            reader = PyPDF2.PdfReader(f)
            for page in reader.pages:
                page_text = page.extract_text()
                if page_text:
                    text_parts.append(page_text)
        return '\n'.join(text_parts)
    except ImportError:
        pass
    try:
        import pdfminer
        from pdfminer.high_level import extract_text
        return extract_text(file_path)
    except ImportError:
        pass
    try:
        import fitz  # PyMuPDF
        doc = fitz.open(file_path)
        text_parts = [page.get_text() for page in doc]
        doc.close()
        return '\n'.join(text_parts)
    except ImportError:
        pass
    return ""


def _extract_docx(file_path: str) -> str:
    """提取 Word(docx) 文本"""
    try:
        from docx import Document
        doc = Document(file_path)
        return '\n'.join(p.text for p in doc.paragraphs)
    except ImportError:
        return ""


def _extract_doc(file_path: str) -> str:
    """提取旧版 Word(doc) 文本（需 antiword 或 catdoc）"""
    import subprocess
    try:
        result = subprocess.run(['antiword', file_path], capture_output=True, text=True, timeout=10)
        if result.returncode == 0 and result.stdout.strip():
            return result.stdout
    except Exception:
        pass
    try:
        result = subprocess.run(['catdoc', file_path], capture_output=True, text=True, timeout=10)
        if result.returncode == 0:
            return result.stdout
    except Exception:
        pass
    return ""


def extract_from_url(url: str) -> dict:
    """从 URL 提取网页文本"""
    import httpx

    try:
        response = httpx.get(url, timeout=30.0, follow_redirects=True)
        response.raise_for_status()
        html = response.text
    except Exception as e:
        return {"error": f"URL 获取失败: {e}"}

    text = strip_html(html)
    return {
        "title": url,
        "content": text,
    }


def extract_from_text(title: str, text: str) -> dict:
    """从纯文本提取"""
    return {
        "title": title,
        "content": text,
    }
