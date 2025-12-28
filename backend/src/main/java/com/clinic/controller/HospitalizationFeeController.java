package com.clinic.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.clinic.common.Result;
import com.clinic.entity.HospitalizationFee;
import com.clinic.service.HospitalizationFeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/hospitalization-fee")
public class HospitalizationFeeController {

    @Autowired
    private HospitalizationFeeService hospitalizationFeeService;

    @GetMapping("/page")
    public Result<Page<HospitalizationFee>> getPage(@RequestParam(defaultValue = "1") Integer current,
                                                     @RequestParam(defaultValue = "10") Integer size,
                                                     @RequestParam(required = false) String patientName) {
        Page<HospitalizationFee> page = hospitalizationFeeService.getFeePage(current, size, patientName);
        return Result.success(page);
    }

    @GetMapping("/{id}")
    public Result<HospitalizationFee> getById(@PathVariable Long id) {
        HospitalizationFee fee = hospitalizationFeeService.getById(id);
        return Result.success(fee);
    }

    @PostMapping
    public Result<String> save(@RequestBody HospitalizationFee fee) {
        boolean success = hospitalizationFeeService.save(fee);
        return success ? Result.success("添加成功") : Result.error("添加失败");
    }

    @PutMapping
    public Result<String> update(@RequestBody HospitalizationFee fee) {
        boolean success = hospitalizationFeeService.updateById(fee);
        return success ? Result.success("更新成功") : Result.error("更新失败");
    }

    @DeleteMapping("/{id}")
    public Result<String> delete(@PathVariable Long id) {
        boolean success = hospitalizationFeeService.removeById(id);
        return success ? Result.success("删除成功") : Result.error("删除失败");
    }

    @PutMapping("/pay/{id}")
    public Result<String> pay(@PathVariable Long id) {
        try {
            boolean success = hospitalizationFeeService.payFee(id);
            return success ? Result.success("缴费成功") : Result.error("缴费失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
