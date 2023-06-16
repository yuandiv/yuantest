import json
from pathlib import Path
from typing import Any, List


class JsonSearch():
    def __init__(self, object, mode='json') -> None:
        self.json_object = None
        if (mode == 'json'):
            self.json_object = object
        else:
            self.json_object = json.loads(object)
        self.value_list = []

    def __search_value(self, json_object, key: str) -> List:
        for k in json_object:
            if (k == key):
                self.value_list.append(json_object[k])

            if (isinstance(k, dict)):
                self.__search_value(k, key)
            elif (isinstance(json_object[k], dict)):
                self.__search_value(json_object[k], key)

            elif (isinstance(k, list)):
                for item in k:
                    if (isinstance(item, dict)):
                        self.__search_value(item, key)
            elif (isinstance(json_object[k], list)):
                for item in json_object[k]:
                    if (isinstance(item, dict)):
                        self.__search_value(item, key)
        return

    def serach_all_value(self, key: str):
        self.value_list = []
        self.__search_value(self.json_object, key)
        return self.value_list


def flatten(items: list):
    for x in items:
        if isinstance(x, list):
            yield from flatten(x)
        else:
            yield x
