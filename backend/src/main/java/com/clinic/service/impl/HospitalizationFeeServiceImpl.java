package com.clinic.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.clinic.entity.HospitalizationFee;
import com.clinic.mapper.HospitalizationFeeMapper;
import com.clinic.service.HospitalizationFeeService;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

@Service
public class HospitalizationFeeServiceImpl extends ServiceImpl<HospitalizationFeeMapper, HospitalizationFee> implements HospitalizationFeeService {

    @Override
    public Page<HospitalizationFee> getFeePage(Integer current, Integer size, String patientName) {
        Page<HospitalizationFee> page = new Page<>(current, size);
        LambdaQueryWrapper<HospitalizationFee> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(patientName)) {
            wrapper.like(HospitalizationFee::getPatientName, patientName);
        }
        wrapper.orderByDesc(HospitalizationFee::getFeeDate);
        return page(page, wrapper);
    }

    @Override
    public boolean payFee(Long id) {
        HospitalizationFee fee = getById(id);
        if (fee == null) {
            throw new RuntimeException("收费记录不存在");
        }
        if ("已缴费".equals(fee.getStatus())) {
            throw new RuntimeException("该费用已缴费");
        }
        fee.setStatus("已缴费");
        return updateById(fee);
    }
}
