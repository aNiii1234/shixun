package com.clinic.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.clinic.entity.Registration;
import com.clinic.mapper.RegistrationMapper;
import com.clinic.service.RegistrationService;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

@Service
public class RegistrationServiceImpl extends ServiceImpl<RegistrationMapper, Registration> implements RegistrationService {

    @Override
    public Page<Registration> getRegistrationPage(Integer current, Integer size, String patientName) {
        Page<Registration> page = new Page<>(current, size);
        LambdaQueryWrapper<Registration> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(patientName)) {
            wrapper.like(Registration::getPatientName, patientName);
        }
        wrapper.orderByDesc(Registration::getRegistrationTime);
        return page(page, wrapper);
    }
}
