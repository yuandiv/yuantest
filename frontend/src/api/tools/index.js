import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/base";

// 常用工具接口
export function generalExecutor(data) {
  return request({
    url: `/tools/general`,
    method: 'post',
    data: data
  })
}
