import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/base";

// 启动常用工具接口，设置接口超时时间为 36000000 毫秒，10小时
export function generalExecutor(data) {
  return request({
    url: `/tools/general/`,
    method: 'post',
    data: data,
    timeout: 36000000,
  })
}
