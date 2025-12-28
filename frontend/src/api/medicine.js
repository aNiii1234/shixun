import request from '@/utils/request'

export default {
  getPage(current, size, name) {
    return request({
      url: '/medicine/page',
      method: 'get',
      params: { current, size, name }
    })
  },
  getById(id) {
    return request({
      url: `/medicine/${id}`,
      method: 'get'
    })
  },
  save(data) {
    return request({
      url: '/medicine',
      method: 'post',
      data
    })
  },
  update(data) {
    return request({
      url: '/medicine',
      method: 'put',
      data
    })
  },
  delete(id) {
    return request({
      url: `/medicine/${id}`,
      method: 'delete'
    })
  },
  getList() {
    return request({
      url: '/medicine/list',
      method: 'get'
    })
  }
}
