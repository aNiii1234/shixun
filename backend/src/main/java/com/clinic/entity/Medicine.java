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
@TableName("medicine")
public class Medicine implements Serializable {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String name;

    private String specification;

    private String manufacturer;

    private Long supplierId;

    private Integer stockQuantity;

    private BigDecimal unitPrice;

    private String unit;

    private LocalDate expiryDate;

    private LocalDateTime createTime;

    private LocalDateTime updateTime;
}
