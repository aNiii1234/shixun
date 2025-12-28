package com.clinic.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.clinic.common.Result;
import com.clinic.entity.MedicineSale;
import com.clinic.service.MedicineSaleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/medicine-sale")
public class MedicineSaleController {

    @Autowired
    private MedicineSaleService medicineSaleService;

    @GetMapping("/page")
    public Result<Page<MedicineSale>> getPage(@RequestParam(defaultValue = "1") Integer current,
                                               @RequestParam(defaultValue = "10") Integer size,
                                               @RequestParam(required = false) String medicineName) {
        Page<MedicineSale> page = medicineSaleService.getSalePage(current, size, medicineName);
        return Result.success(page);
    }

    @PostMapping("/sale")
    public Result<String> sale(@RequestBody MedicineSale medicineSale) {
        try {
            boolean success = medicineSaleService.sale(medicineSale);
            return success ? Result.success("销售成功") : Result.error("销售失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    @GetMapping("/{id}")
    public Result<MedicineSale> getById(@PathVariable Long id) {
        MedicineSale sale = medicineSaleService.getById(id);
        return Result.success(sale);
    }
}
