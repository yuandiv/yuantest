import ujson
import traceback
from pathlib import Path


def read_file(file: Path = None, mode='content'):
    content = ''
    with open(file, 'r') as f:
        if (mode == 'content'):
            content = f.read()
        else:
            content = f.readlines()
        try:
            return content.decode(encoding='utf-8', errors='ignore')
        except (UnicodeError, AttributeError):
            return content


def check_duplicate_keys(pairs):
    '''
    检查JSON对象中是否存在重复的键
    '''
    keys = set()
    for key, _ in pairs:
        if key in keys:
            raise ValueError(f"非标准JSON，重复键: {key}")
        keys.add(key)
    return dict(pairs)


def json_in_file(file_path: Path = None, duplicate_check: bool = False, read_file_func: object = read_file):
    try:
        # 如果文件为标准 JSON，直接loads
        content = read_file_func(file_path)
        json_obj = ujson.loads(
            content, object_pairs_hook=check_duplicate_keys) if duplicate_check else ujson.loads(content)
    except:
        try:
            # 如果文件中一行为一个JSON，则读取所有行，并将其转换为JSON数组
            content = read_file_func(file_path, 'lines')
            content = '[' + ','.join(content) + ']'
            json_obj = ujson.loads(
                content, object_pairs_hook=check_duplicate_keys) if duplicate_check else ujson.loads(content)
        except:
            raise Exception(f'{file_path} 文件读取失败:\n' +
                            traceback.format_exc())
    return json_obj
