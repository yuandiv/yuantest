import json

class File():
    def __init__(self, path) -> None:
        self.__path = path

    def read_content(self):
        """读取文件内容"""
        with open(self.__path, mode='r',encoding='utf-8',errors='ignore') as f:
            content = f.read()
            return content

    def read_json(self):
        """读取JSON文件内容"""
        with open(self.__path,mode='r',encoding='utf-8',errors='ignore') as f:
            return json.loads(f.read())