import request from '@/utils/request'

export default {
  getPage(current, size, patientName) {
    return request({
      url: '/registration/page',
      method: 'get',
      params: { current, size, patientName }
    })
  },
  getById(id) {
    return request({
      url: `/registration/${id}`,
      method: 'get'
    })
  },
  save(data) {
    return request({
      url: '/registration',
      method: 'post',
      data
    })
  },
  update(data) {
    return request({
      url: '/registration',
      method: 'put',
      data
    })
  },
  delete(id) {
    return request({
      url: `/registration/${id}`,
      method: 'delete'
    })
  }
}
