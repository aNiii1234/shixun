import request from '@/utils/request'

export default {
  getPage(current, size, name) {
    return request({
      url: '/patient/page',
      method: 'get',
      params: { current, size, name }
    })
  },
  getById(id) {
    return request({
      url: `/patient/${id}`,
      method: 'get'
    })
  },
  save(data) {
    return request({
      url: '/patient',
      method: 'post',
      data
    })
  },
  update(data) {
    return request({
      url: '/patient',
      method: 'put',
      data
    })
  },
  delete(id) {
    return request({
      url: `/patient/${id}`,
      method: 'delete'
    })
  },
  getList() {
    return request({
      url: '/patient/list',
      method: 'get'
    })
  }
}
