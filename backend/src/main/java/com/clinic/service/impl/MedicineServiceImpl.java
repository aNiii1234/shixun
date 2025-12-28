package com.clinic.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.clinic.entity.Medicine;
import com.clinic.mapper.MedicineMapper;
import com.clinic.service.MedicineService;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

@Service
public class MedicineServiceImpl extends ServiceImpl<MedicineMapper, Medicine> implements MedicineService {

    @Override
    public Page<Medicine> getMedicinePage(Integer current, Integer size, String name) {
        Page<Medicine> page = new Page<>(current, size);
        LambdaQueryWrapper<Medicine> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(name)) {
            wrapper.like(Medicine::getName, name);
        }
        wrapper.orderByDesc(Medicine::getCreateTime);
        return page(page, wrapper);
    }

    @Override
    public boolean updateStock(Long medicineId, Integer quantity) {
        Medicine medicine = getById(medicineId);
        if (medicine == null) {
            return false;
        }
        Integer currentStock = medicine.getStockQuantity();
        if (currentStock < quantity) {
            throw new RuntimeException("库存不足");
        }
        medicine.setStockQuantity(currentStock - quantity);
        return updateById(medicine);
    }
}
