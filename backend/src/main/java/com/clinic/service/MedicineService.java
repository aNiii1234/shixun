package com.clinic.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.clinic.entity.Medicine;

public interface MedicineService extends IService<Medicine> {

    Page<Medicine> getMedicinePage(Integer current, Integer size, String name);

    boolean updateStock(Long medicineId, Integer quantity);
}
