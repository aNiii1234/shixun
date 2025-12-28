package com.clinic.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.clinic.entity.Registration;

public interface RegistrationService extends IService<Registration> {

    Page<Registration> getRegistrationPage(Integer current, Integer size, String patientName);
}
