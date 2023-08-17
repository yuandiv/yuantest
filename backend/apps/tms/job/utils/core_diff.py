from deepdiff import DeepDiff
from deepdiff.helper import CannotCompare


class CoreDiff(DeepDiff):
    def __init__(self, t1, t2, compare_mode='==', **kwargs) -> None:
        self.compare_mode = compare_mode
        t1 = t1.split(',') if (isinstance(t1, str)) else t1
        t2 = t2.split(',') if (isinstance(t2, str)) else t2
        super().__init__(t1, t2, **kwargs)

    def compare(self):
        try:
            if (self.t1 and self.t2):
                type_changes = self.get('type_changes')
                values_changed = self.get('values_changed')
                set_item_added = self.get('set_item_added')
                set_item_removed = self.get('set_item_removed')
                attribute_added  = self.get('attribute_added')
                attribute_removed = self.get('attribute_removed')
                repetition_change = self.get('repetition_change')
                iterable_item_added = self.get('iterable_item_added')
                iterable_item_moved = self.get('iterable_item_moved')
                iterable_item_removed = self.get('iterable_item_removed')
                dictionary_item_added = self.get('dictionary_item_added')
                dictionary_item_removed = self.get('dictionary_item_removed')
                if (self.compare_mode == '>'):
                    return True == (not type_changes and not values_changed and not iterable_item_added and (iterable_item_removed or repetition_change))
                elif (self.compare_mode == '>='):
                    return True == (not type_changes and not values_changed and not iterable_item_added and (iterable_item_removed or repetition_change)) or not self
                elif (self.compare_mode == '<'):
                    return True == (not type_changes and not values_changed and not iterable_item_removed and (iterable_item_added or repetition_change))
                elif (self.compare_mode == '<='):
                    return True == (not type_changes and not values_changed and not iterable_item_removed and (iterable_item_added or repetition_change)) or not self
                elif (self.compare_mode == '!='):
                    return True == (self)
                else:
                    return False == (self)
            else:
                return False
        except Exception:
            raise CannotCompare() from None

    def __str__(self) -> str:
        return super().__str__()
