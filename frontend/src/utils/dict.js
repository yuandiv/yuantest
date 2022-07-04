import { getDicts } from '@/api/system/dict/data'

/**
 * 获取字典数据
 */
export function useDict(...args) {
  const res = ref({});
  return (() => {
    args.forEach((d, index) => {
      res.value[d] = [];
      getDicts(d).then(resp => {
        res.value[d] = resp.data.rows.map(p => ({ label: p.label, value: p.value, elTagType: p.classes }))
      })
    })
    return toRefs(res.value);
  })()
}