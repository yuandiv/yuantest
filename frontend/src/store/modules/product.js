import { listProduct, getProduct, getFirstProduct } from '@/api/pms/product'

const useProductStore = defineStore(
  'product',
  {
    state: () => ({
      currentProduct: null,
      productList: []
    }),
    actions: {
      setCurrentProduct(product) {
        this.currentProduct = product
        if (product && product.id) {
          localStorage.setItem('currentProductId', product.id)
        } else {
          localStorage.removeItem('currentProductId')
        }
      },
      async loadProductList() {
        const res = await listProduct({ nopaginate: true })
        this.productList = res.data || []
        return this.productList
      },
      async initProduct() {
        // 加载产品列表
        await this.loadProductList()
        // 从 localStorage 恢复
        const savedId = localStorage.getItem('currentProductId')
        if (savedId) {
          const found = this.productList.find(p => p.id === Number(savedId))
          if (found) {
            this.currentProduct = found
            return
          }
          // 列表中未找到，尝试从 API 获取
          try {
            const res = await getProduct(savedId)
            this.currentProduct = res.data
            return
          } catch {
            // 产品可能已删除，继续走默认逻辑
          }
        }
        // 无保存记录或已失效，获取第一个产品
        if (this.productList.length > 0) {
          this.currentProduct = this.productList[0]
          localStorage.setItem('currentProductId', this.productList[0].id)
        } else {
          try {
            const res = await getFirstProduct()
            this.currentProduct = res.data
            if (this.currentProduct) {
              localStorage.setItem('currentProductId', this.currentProduct.id)
            }
          } catch {
            this.currentProduct = null
          }
        }
      }
    }
  })

export default useProductStore
