import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/base";

// 查询缺陷详细
export function getRes(id) {
  return request({
    url: `/tools/switch/${id}/`,
    method: 'get'
  })
}
