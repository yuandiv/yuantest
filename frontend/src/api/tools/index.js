import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/base";

// 查询缺陷详细
export function getSwitch(data) {
  return request({
    url: `/tools/switch`,
    method: 'post',
    data: data
  })
}
