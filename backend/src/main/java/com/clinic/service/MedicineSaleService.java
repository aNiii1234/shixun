package com.clinic.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.clinic.entity.MedicineSale;

public interface MedicineSaleService extends IService<MedicineSale> {

    Page<MedicineSale> getSalePage(Integer current, Integer size, String medicineName);

    boolean sale(MedicineSale medicineSale);
}
