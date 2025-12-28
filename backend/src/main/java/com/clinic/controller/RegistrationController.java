package com.clinic.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.clinic.common.Result;
import com.clinic.entity.Registration;
import com.clinic.service.RegistrationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/registration")
public class RegistrationController {

    @Autowired
    private RegistrationService registrationService;

    @GetMapping("/page")
    public Result<Page<Registration>> getPage(@RequestParam(defaultValue = "1") Integer current,
                                               @RequestParam(defaultValue = "10") Integer size,
                                               @RequestParam(required = false) String patientName) {
        Page<Registration> page = registrationService.getRegistrationPage(current, size, patientName);
        return Result.success(page);
    }

    @GetMapping("/{id}")
    public Result<Registration> getById(@PathVariable Long id) {
        Registration registration = registrationService.getById(id);
        return Result.success(registration);
    }

    @PostMapping
    public Result<String> save(@RequestBody Registration registration) {
        boolean success = registrationService.save(registration);
        return success ? Result.success("挂号成功") : Result.error("挂号失败");
    }

    @PutMapping
    public Result<String> update(@RequestBody Registration registration) {
        boolean success = registrationService.updateById(registration);
        return success ? Result.success("更新成功") : Result.error("更新失败");
    }

    @DeleteMapping("/{id}")
    public Result<String> delete(@PathVariable Long id) {
        boolean success = registrationService.removeById(id);
        return success ? Result.success("删除成功") : Result.error("删除失败");
    }
}
