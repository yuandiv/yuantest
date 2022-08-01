import useDictStore from '@/store/modules/dict'
import { getDatas } from '@/api/system/dict/data'

/**
 * 获取字典数据
 */
export function useDict(...args) {
  const res = ref({});
  return (() => {
    args.forEach((dictType, index) => {
      res.value[dictType] = [];
      const dicts = useDictStore().getDict(dictType);
      if (dicts) {
        res.value[dictType] = dicts;
      } else {
        getDatas(dictType).then(resp => {
          res.value[dictType] = resp.data.rows.map(p => ({ label: p.label, value: p.value, elTagType: p.tagType, elTagClass: p.tagClass }))
          useDictStore().setDict(dictType, res.value[dictType]);
        })
      }
    })
    return toRefs(res.value);
  })()
}