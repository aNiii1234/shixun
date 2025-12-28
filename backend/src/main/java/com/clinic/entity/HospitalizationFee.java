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
@TableName("hospitalization_fee")
public class HospitalizationFee implements Serializable {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long patientId;

    private String patientName;

    private String feeType;

    private BigDecimal amount;

    private String description;

    private LocalDate feeDate;

    private String status;

    private LocalDateTime createTime;

    private LocalDateTime updateTime;
}
