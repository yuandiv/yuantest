from deepdiff import DeepDiff
from deepdiff.helper import CannotCompare


class CoreDiff(DeepDiff):
    def __init__(self, t1, t2, compare_mode='==', **kwargs) -> None:
        self.new_value = "new_value"
        self.old_value = "old_value"
        self.values_changed = 'values_changed'
        self.type_changes = 'type_changes'
        self.set_item_added = 'set_item_added'
        self.set_item_removed = 'set_item_removed'
        self.iterable_item_added = 'iterable_item_added'
        self.iterable_item_removed = 'iterable_item_removed'
        self.dictionary_item_added = 'dictionary_item_added'
        self.dictionary_item_removed = 'dictionary_item_removed'
        self.compare_mode = compare_mode
        t1 = t1.split(',') if (isinstance(t1, str)) else t1
        t2 = t2.split(',') if (isinstance(t2, str)) else t2
        super().__init__(t1, t2, **kwargs)

    def compare(self):
        try:
            if (self.t1 and self.t2):
                if (self.compare_mode == '>'):
                    return True == (not self.values_changed and not self.get(self.iterable_item_added) and self.get(self.iterable_item_removed))
                elif (self.compare_mode == '>='):
                    return True == (not self.values_changed and not self.get(self.iterable_item_added))
                elif (self.compare_mode == '<'):
                    return True == (not self.values_changed and not self.get(self.iterable_item_removed) and self.get(self.iterable_item_added))    
                elif (self.compare_mode == '<='):
                    return True == (not self.values_changed and not self.get(self.iterable_item_removed))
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
