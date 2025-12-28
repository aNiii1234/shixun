package com.clinic.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.clinic.entity.Medicine;
import com.clinic.entity.MedicineSale;
import com.clinic.mapper.MedicineSaleMapper;
import com.clinic.service.MedicineSaleService;
import com.clinic.service.MedicineService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

@Service
public class MedicineSaleServiceImpl extends ServiceImpl<MedicineSaleMapper, MedicineSale> implements MedicineSaleService {

    @Autowired
    private MedicineService medicineService;

    @Override
    public Page<MedicineSale> getSalePage(Integer current, Integer size, String medicineName) {
        Page<MedicineSale> page = new Page<>(current, size);
        LambdaQueryWrapper<MedicineSale> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(medicineName)) {
            wrapper.like(MedicineSale::getMedicineName, medicineName);
        }
        wrapper.orderByDesc(MedicineSale::getSaleDate);
        return page(page, wrapper);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean sale(MedicineSale medicineSale) {
        Medicine medicine = medicineService.getById(medicineSale.getMedicineId());
        if (medicine == null) {
            throw new RuntimeException("药品不存在");
        }

        Integer currentStock = medicine.getStockQuantity();
        if (currentStock < medicineSale.getQuantity()) {
            throw new RuntimeException("库存不足，当前库存：" + currentStock);
        }

        medicineSale.setMedicineName(medicine.getName());
        medicineSale.setUnitPrice(medicine.getUnitPrice());
        medicineSale.setTotalPrice(medicine.getUnitPrice().multiply(new java.math.BigDecimal(medicineSale.getQuantity())));

        boolean updateSuccess = medicineService.updateStock(medicineSale.getMedicineId(), medicineSale.getQuantity());
        if (!updateSuccess) {
            throw new RuntimeException("更新库存失败");
        }

        return save(medicineSale);
    }
}
