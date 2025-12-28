package com.clinic.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("registration")
public class Registration implements Serializable {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long patientId;

    private String patientName;

    private String department;

    private String doctor;

    private LocalDate registrationDate;

    private LocalDateTime registrationTime;

    private String status;

    private BigDecimal fee;

    private LocalDateTime createTime;

    private LocalDateTime updateTime;
}
