from deepdiff import DeepDiff
from deepdiff.helper import CannotCompare


class CoreDiff(DeepDiff):
    def __init__(self, t1, t2, compare_mode='==', **kwargs) -> None:
        self.item_added = 'iterable_item_added'
        self.item_removed = 'iterable_item_removed'
        self.compare_mode = compare_mode
        t1 = t1.split(',') if (isinstance(t1, str)) else t1
        t2 = t2.split(',') if (isinstance(t2, str)) else t2
        super().__init__(t1, t2, **kwargs)

    def compare(self):
        try:
            if (self.t1 and self.t2):
                if (self.compare_mode == '>'):
                    return True if (not self.get(self.item_added) and self.get(self.item_removed)) else False
                elif (self.compare_mode == '<'):
                    return True if (not self.get(self.item_removed) and self.get(self.item_added)) else False
                elif (self.compare_mode == '>='):
                    return True if (not self.get(self.item_added) or self.get(self.item_removed)) else False
                elif (self.compare_mode == '<='):
                    return True if (not self.get(self.item_removed) or self.get(self.item_added)) else False
                elif (self.compare_mode == '!='):
                    return True if (self) else False
                else:
                    return False if (self) else True
            else:
                return False
        except Exception:
            raise CannotCompare() from None

    def __str__(self) -> str:
        return super().__str__()
