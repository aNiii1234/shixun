import request from '@/utils/request'

export default {
  getPage(current, size, patientName) {
    return request({
      url: '/hospitalization-fee/page',
      method: 'get',
      params: { current, size, patientName }
    })
  },
  getById(id) {
    return request({
      url: `/hospitalization-fee/${id}`,
      method: 'get'
    })
  },
  save(data) {
    return request({
      url: '/hospitalization-fee',
      method: 'post',
      data
    })
  },
  update(data) {
    return request({
      url: '/hospitalization-fee',
      method: 'put',
      data
    })
  },
  delete(id) {
    return request({
      url: `/hospitalization-fee/${id}`,
      method: 'delete'
    })
  },
  pay(id) {
    return request({
      url: `/hospitalization-fee/pay/${id}`,
      method: 'put'
    })
  }
}
