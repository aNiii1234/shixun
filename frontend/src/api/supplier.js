import request from '@/utils/request'

export default {
  getPage(current, size, name) {
    return request({
      url: '/supplier/page',
      method: 'get',
      params: { current, size, name }
    })
  },
  getById(id) {
    return request({
      url: `/supplier/${id}`,
      method: 'get'
    })
  },
  save(data) {
    return request({
      url: '/supplier',
      method: 'post',
      data
    })
  },
  update(data) {
    return request({
      url: '/supplier',
      method: 'put',
      data
    })
  },
  delete(id) {
    return request({
      url: `/supplier/${id}`,
      method: 'delete'
    })
  },
  getList() {
    return request({
      url: '/supplier/list',
      method: 'get'
    })
  }
}
