package com.clinic.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.clinic.entity.Supplier;

public interface SupplierService extends IService<Supplier> {

    Page<Supplier> getSupplierPage(Integer current, Integer size, String name);
}
