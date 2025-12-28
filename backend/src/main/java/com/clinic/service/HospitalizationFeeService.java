package com.clinic.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.clinic.entity.HospitalizationFee;

public interface HospitalizationFeeService extends IService<HospitalizationFee> {

    Page<HospitalizationFee> getFeePage(Integer current, Integer size, String patientName);

    boolean payFee(Long id);
}
