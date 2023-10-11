import ast
from deepdiff import DeepDiff
from deepdiff.helper import CannotCompare


class CoreDiff(DeepDiff):
    def __init__(self, t1, t2, compare_mode='==', ignore_order=True, **kwargs) -> None:
        self.compare_mode = compare_mode
        f_t1 = self.formater(t1)
        f_t2 = self.formater(t2)
        s_t1 = sorted(f_t1) if(ignore_order) else f_t1
        s_t2 = sorted(f_t2) if(ignore_order) else f_t2
        super().__init__(s_t1, s_t2, **kwargs)

    def formater(self, data):
        try:
            return ast.literal_eval(data) if (isinstance(data, str)) else data
        except:
            return data if (isinstance(data, list)) else [data]

    def compare(self):
        try:
            if (self.t1 and self.t2):
                # 类型变化的差异，即两个对象的类型不同。
                type_changes = self.get('type_changes')
                # 数值变化的差异，即两个对象相同位置的值不同。
                values_changed = self.get('values_changed')
                # 可迭代对象中新增的元素。
                iterable_item_added = self.get('iterable_item_added')
                iterable_item_moved = self.get('iterable_item_moved')
                # 可迭代对象中被移除的元素。
                iterable_item_removed = self.get('iterable_item_removed')
                if (self.compare_mode == '>'):
                    return True if (not type_changes and not values_changed and not iterable_item_added and iterable_item_removed) else False
                elif (self.compare_mode == '>='):
                    return True if (not type_changes and not values_changed and not iterable_item_added and iterable_item_removed) or not self else False
                elif (self.compare_mode == '<'):
                    return True if (not type_changes and not values_changed and not iterable_item_removed and iterable_item_added) else False
                elif (self.compare_mode == '<='):
                    return True if (not type_changes and not values_changed and not iterable_item_removed and iterable_item_added) or not self else False
                elif (self.compare_mode == '!='):
                    return True if self else False
                else:
                    return False if self else True
            else:
                return False
        except Exception:
            raise CannotCompare() from None

    def __str__(self) -> str:
        return super().__str__()
