package com.clinic.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.clinic.common.Result;
import com.clinic.entity.Medicine;
import com.clinic.service.MedicineService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/medicine")
public class MedicineController {

    @Autowired
    private MedicineService medicineService;

    @GetMapping("/page")
    public Result<Page<Medicine>> getPage(@RequestParam(defaultValue = "1") Integer current,
                                           @RequestParam(defaultValue = "10") Integer size,
                                           @RequestParam(required = false) String name) {
        Page<Medicine> page = medicineService.getMedicinePage(current, size, name);
        return Result.success(page);
    }

    @GetMapping("/{id}")
    public Result<Medicine> getById(@PathVariable Long id) {
        Medicine medicine = medicineService.getById(id);
        return Result.success(medicine);
    }

    @PostMapping
    public Result<String> save(@RequestBody Medicine medicine) {
        boolean success = medicineService.save(medicine);
        return success ? Result.success("添加成功") : Result.error("添加失败");
    }

    @PutMapping
    public Result<String> update(@RequestBody Medicine medicine) {
        boolean success = medicineService.updateById(medicine);
        return success ? Result.success("更新成功") : Result.error("更新失败");
    }

    @DeleteMapping("/{id}")
    public Result<String> delete(@PathVariable Long id) {
        boolean success = medicineService.removeById(id);
        return success ? Result.success("删除成功") : Result.error("删除失败");
    }

    @GetMapping("/list")
    public Result<java.util.List<Medicine>> list() {
        java.util.List<Medicine> list = medicineService.list();
        return Result.success(list);
    }
}
