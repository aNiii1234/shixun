package com.clinic.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.clinic.entity.Patient;

public interface PatientService extends IService<Patient> {

    Page<Patient> getPatientPage(Integer current, Integer size, String name);
}
