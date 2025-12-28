import request from '@/utils/request'

export default {
  getPage(current, size, medicineName) {
    return request({
      url: '/medicine-sale/page',
      method: 'get',
      params: { current, size, medicineName }
    })
  },
  getById(id) {
    return request({
      url: `/medicine-sale/${id}`,
      method: 'get'
    })
  },
  sale(data) {
    return request({
      url: '/medicine-sale/sale',
      method: 'post',
      data
    })
  }
}
